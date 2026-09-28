From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.llvm (staging-next)
Date: Mon, 28 Sep 2026 05:27:53 +0000
Message-ID: <565696.c5864041601@nixpkgs.nixlore.dev>
In-Reply-To: <565696@nixpkgs.nixlore.dev>
References: <565696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565696#issuecomment-5864041601
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related FYI: `python3Packages.torchWithRocm` still regresses in the current `staging-next`
https://hydra.nixos.org/build/346878974/step/2/log/tail
(with ~500 jobs being blocked by that, apparently)
