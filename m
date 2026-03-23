From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Mon, 23 Mar 2026 17:43:07 +0000
Message-ID: <502650.rc2976581821@nixpkgs.nixlore.dev>
In-Reply-To: <502650@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r2976581821
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmd-server/web-ui.nix b/pkgs/by-name/fm/fmd-server/web-ui.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "fmd-server-web-ui";
> +  version = "0.14.1";
> +  src = fetchFromGitLab {
> +    owner = "fmd-foss";
> +    repo = "fmd-server";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-UmiYtriLC9qztv7nW+1tFpYv9I0NAOsApAJWP72OINg=";
> +  };

You have it written already in the main `package.nix` expression.
