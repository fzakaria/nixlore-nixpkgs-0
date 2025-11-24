From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpegli: init at 0-unstable-2025-02-11
Date: Mon, 24 Nov 2025 08:25:32 +0000
Message-ID: <462987.rc2555088255@nixpkgs.nixlore.dev>
In-Reply-To: <462987.rc2539739224@nixpkgs.nixlore.dev>
References: <462987@nixpkgs.nixlore.dev> <462987.rc2539739224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462987#discussion_r2555088255
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpegli/package.nix b/pkgs/by-name/jp/jpegli/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  version = "0-unstable-2025-02-11";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "jpegli";
> +    rev = "bc19ca2393f79bfe0a4a9518f77e4ad33ce1ab7a";
> +    hash = "sha256-8th+QHLOoAIbSJwFyaBxUXoCXwj7K7rgg/cCK7LgOb0=";
> +    fetchSubmodules = true;

@dotlambda do you have more comments? can we get this merged :crossed_fingers: ?
