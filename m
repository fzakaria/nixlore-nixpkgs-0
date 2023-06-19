From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Mon, 19 Jun 2023 23:33:50 +0000
Message-ID: <238557.rc1234554111@nixpkgs.nixlore.dev>
In-Reply-To: <238557.rc1234390870@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.rc1234390870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1234554111
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -10,119 +10,163 @@ let
>      dir = "bin";
>      isExecutable = true;
>    });

@jtojnar done. I'm afraid the diff of the second commit is still quite large though, since things moved around quite a bit.
