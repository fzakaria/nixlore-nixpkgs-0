From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aonsoku: 0.9.1 -> 0.10.2
Date: Sat, 07 Feb 2026 23:33:13 +0000
Message-ID: <473896.rc2778230641@nixpkgs.nixlore.dev>
In-Reply-To: <473896.patch.1db43f062167@nixpkgs.nixlore.dev>
References: <473896@nixpkgs.nixlore.dev> <473896.patch.1db43f062167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473896#discussion_r2778230641
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -28918,6 +28689,11 @@
>      githubId = 3028542;
>      name = "Guillermo NWDD";
>    };
> +  xoconoch = {
> +    name = "Xoconoch";
> +    github = "Xoconoch";
> +    githubId = 93692082;
> +  };

Seperate this into its own commit. 

first this change under "maintainers: add Xoconoch"
and then the actual package update as a seperate commit
