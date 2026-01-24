From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] variety: 0.8.13 -> 0.9.0-b1
Date: Sat, 24 Jan 2026 20:27:15 +0000
Message-ID: <477721.rc2724584186@nixpkgs.nixlore.dev>
In-Reply-To: <477721@nixpkgs.nixlore.dev>
References: <477721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477721#discussion_r2724584186
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -28291,6 +28297,11 @@
>      githubId = 5185341;
>      name = "Will Cohen";
>    };
> +  willfish = {
> +    github = "willfish";
> +    githubId = 8156884;
> +    name = "William Fish";
> +  };

please split this change into a separate commit titled `maintainers: add willfish` that precedes the version bump
