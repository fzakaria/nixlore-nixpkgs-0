From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Wed, 28 Jan 2026 06:27:31 +0000
Message-ID: <478011.rc2735049583@nixpkgs.nixlore.dev>
In-Reply-To: <478011.rc2676221564@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.rc2676221564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2735049583
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,235 @@
> +{
> +  fetchFromGitHub,
> +  python312,

Yes, it is a strict requirement. Because of this https://github.com/NixOS/nixpkgs/blob/bfc1b8a4574108ceef22f02bafcf6611380c100d/pkgs/development/python-modules/django/4.nix#L50
