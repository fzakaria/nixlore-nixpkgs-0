From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-05-08
Date: Tue, 19 May 2026 09:16:25 +0000
Message-ID: <517946.c4486253825@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946#issuecomment-4486253825
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.torchvision` won't accept the `.mpmath` upgrade
  https://hydra.nixos.org/build/329161512/nixlog/1/tail
   (not critical I guess, but a couple hundred jobs depend on it)
  maintainer: @GaetanLepage
  Fixed by 1b247b3448bbb1903b14f2e6af7ecf1908f35e6c
