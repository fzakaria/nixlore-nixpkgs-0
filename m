From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julec.hook: init
Date: Wed, 22 Oct 2025 14:00:42 +0000
Message-ID: <452762.rc2452211339@nixpkgs.nixlore.dev>
In-Reply-To: <452762.patch.155bcc68661d@nixpkgs.nixlore.dev>
References: <452762@nixpkgs.nixlore.dev> <452762.patch.155bcc68661d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452762#discussion_r2452211339
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/julec/test/default.nix b/pkgs/by-name/ju/julec/test/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = ./hello-jule;
> +
> +  nativeBuildInputs = [ julec.hook ];
> +
> +  doCheck = true;
> +
> +  JULE_SRC_DIR = ".";

I'd prefer that this SCREAMING_CASE option wasn't necessary. I think if you move the files around we can avoid it; the example that's in Nixpkgs should reflect the defaults, in my view.
