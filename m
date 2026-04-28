From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: Add Canokey and Ceph support by default in the full QEMU package
Date: Tue, 28 Apr 2026 10:08:30 +0000
Message-ID: <514045.c4334260104@nixpkgs.nixlore.dev>
In-Reply-To: <514045@nixpkgs.nixlore.dev>
References: <514045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514045#issuecomment-4334260104
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’ve seen the Ceph/`qemuFull` build regress often enough that I wouldn’t feel great having it on by default. IIRC it’s also a substantial closure size increase?
> 
> If we want to expand Canokey I’d feel better about tying it to the NixOS test runner where it’s most likely to be useful. I didn’t come away with a fantastic impression of its maintenance status last time I dealt with it, and the dodgy patched vendored Mbed TLS still worries me even if it’s not a security‐critical component.

Happy to drop Ceph here, but can we have a `qemuTest` attribute then? The NixOS test runner can use and other test harnesses can also use it.
