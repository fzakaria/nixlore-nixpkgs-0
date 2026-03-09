From: "anddani" <anddani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-browser: init at 0.23.3
Date: Mon, 09 Mar 2026 14:16:21 +0000
Message-ID: <498228.rc2905714844@nixpkgs.nixlore.dev>
In-Reply-To: <498228.patch.7e5373f9a7e0@nixpkgs.nixlore.dev>
References: <498228@nixpkgs.nixlore.dev> <498228.patch.7e5373f9a7e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498228#discussion_r2905714844
X-GitHub-Login: anddani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "agent-browser";
> +  version = "0.17.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "vercel-labs";
> +    repo = "agent-browser";
> +    rev = "v${finalAttrs.version}";

Use `tag` instead of `rev`
