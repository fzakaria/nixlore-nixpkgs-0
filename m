From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: replace postBootCommands by a systemd service
Date: Mon, 16 Feb 2026 12:15:33 +0000
Message-ID: <490967.c3908164001@nixpkgs.nixlore.dev>
In-Reply-To: <490967@nixpkgs.nixlore.dev>
References: <490967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490967#issuecomment-3908164001
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well I guess almost every test does, as they use qemu images, right?

Yes but most tests don't care if this works because they don't try to build anything inside the test. This snippet just enables building stuff with the nix daemon inside a VM.
