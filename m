From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upki: change timer trigger
Date: Wed, 14 Oct 2026 04:26:28 +0000
Message-ID: <571447.rc4266763887@nixpkgs.nixlore.dev>
In-Reply-To: <571447.patch.63548f4a43b3@nixpkgs.nixlore.dev>
References: <571447@nixpkgs.nixlore.dev> <571447.patch.63548f4a43b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571447#discussion_r4266763887
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
> @@ -64,7 +77,7 @@ in
>          User = "upki";
>          Group = "upki";
>          ConfigurationDirectory = "upki";
> -        CacheDirectory = "upki";
> +        CacheDirectory = "upki/revocation";

Will this affect existing users?
