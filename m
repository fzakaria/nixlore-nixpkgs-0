From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: Add Canokey and Ceph support by default in the full QEMU package
Date: Tue, 28 Apr 2026 00:07:12 +0000
Message-ID: <514045.c4331370312@nixpkgs.nixlore.dev>
In-Reply-To: <514045@nixpkgs.nixlore.dev>
References: <514045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514045#issuecomment-4331370312
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve seen the Ceph/`qemuFull` build regress often enough that I wouldn’t feel great having it on by default. IIRC it’s also a substantial closure size increase?

If we want to expand Canokey I’d feel better about tying it to the NixOS test runner where it’s most likely to be useful. I didn’t come away with a fantastic impression of its maintenance status last time I dealt with it, and the dodgy patched vendored Mbed TLS still worries me even if it’s not a security‐critical component.
