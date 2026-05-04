From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reitti: init at 4.0.5
Date: Mon, 04 May 2026 11:56:27 +0000
Message-ID: <516461.rc3181334201@nixpkgs.nixlore.dev>
In-Reply-To: <516461.patch.6ef9739ba8b5@nixpkgs.nixlore.dev>
References: <516461@nixpkgs.nixlore.dev> <516461.patch.6ef9739ba8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516461#discussion_r3181334201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reitti/package.nix b/pkgs/by-name/re/reitti/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  xmlstarlet,
> +  jq,
> +  makeWrapper,
> +}:
> +maven.buildMavenPackage {
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

We should keep pname and version at the top and write those somewhere below.
