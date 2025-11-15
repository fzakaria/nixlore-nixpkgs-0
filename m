From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tuxedo-drivers-6.16.9-4.12.2
Date: Sat, 15 Nov 2025 16:06:53 +0000
Message-ID: <447483.c3536626943@nixpkgs.nixlore.dev>
In-Reply-To: <447483@nixpkgs.nixlore.dev>
References: <447483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447483#issuecomment-3536626943
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that fixed it: https://hydra.nixos.org/build/312619295

Drive-by: it seems it's broken for kernels 5.10 and 5.15 though: https://github.com/NixOS/nixpkgs/issues/459759 and [hydra](https://hydra.nixos.org/eval/1820172?filter=tuxedo&compare=1820081&full=#tabs-still-fail)
Upstream does not report any fixes for them in the Debian changelog
