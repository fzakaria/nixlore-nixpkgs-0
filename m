From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.11 iteration 3 - 2026-01-25
Date: Wed, 04 Feb 2026 08:40:28 +0000
Message-ID: <483601.c3846097716@nixpkgs.nixlore.dev>
In-Reply-To: <483601@nixpkgs.nixlore.dev>
References: <483601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483601#issuecomment-3846097716
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python312Packages.notebook`
  https://hydra.nixos.org/build/320807303/nixlog/4/tail
  -report says that about 350 jobs get blocked on that
  
  Note that `python313` version gets dropped because of 652c49568846f7
  I tried updating .notebook to 7.4.5 or latest 7.4.x with intention of supporting newer jupyter* versions, but that didn't help (and the errors didn't make sense to me).
  Maintainers: @GaetanLepage @natsukium @thomasjm
