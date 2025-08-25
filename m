From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code-router: init at 1.0.43
Date: Mon, 25 Aug 2025 19:19:49 +0000
Message-ID: <436853.rc2298918803@nixpkgs.nixlore.dev>
In-Reply-To: <436853.patch.03d1bf8a8fd7@nixpkgs.nixlore.dev>
References: <436853@nixpkgs.nixlore.dev> <436853.patch.03d1bf8a8fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436853#discussion_r2298918803
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-router/package.nix b/pkgs/by-name/cl/claude-code-router/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +
> +let
> +  src = fetchFromGitHub {
> +    owner = "musistudio";
> +    repo = "claude-code-router";
> +    rev = "6ab608943e8e49dc7bdffe14611416c7de32823d";

I've opened https://github.com/musistudio/claude-code-router/issues/707 to try to get tags
