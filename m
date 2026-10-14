From: "Fexiven" <Fexiven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] x1ctl: init at 0.3.0; nixos/x1ctl: init
Date: Wed, 14 Oct 2026 12:17:22 +0000
Message-ID: <573971.c6168137164@nixpkgs.nixlore.dev>
In-Reply-To: <573971@nixpkgs.nixlore.dev>
References: <573971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573971#issuecomment-6168137164
X-GitHub-Login: Fexiven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested on x86_64-linux. PR failed to build due to a source hash mismatch:
> 
> ```
> specified: sha256-Uu0niAcpBn6eqIjV1DE87LadBvsFMW7vv7IRqU94Pcw=
> got:       sha256-MtwbJfJm0jjPn2Tm7U7AT4NzEbbjfnvISVB1yGRbejA=
> ```
> 
> After correcting the source hash locally, the build succeeds and all tests were passed. The GUI also ran natively on Hyprland Wayland after supplying Nix Mesa driver paths on my Arch. Looks good . Thanks for the contribution :)

Thank you, i updated the hash
