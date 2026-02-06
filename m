From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bichon: init at 0.3.7
Date: Fri, 06 Feb 2026 13:59:08 +0000
Message-ID: <485345.rc2774296228@nixpkgs.nixlore.dev>
In-Reply-To: <485345.patch.8a17a1cd0b24@nixpkgs.nixlore.dev>
References: <485345@nixpkgs.nixlore.dev> <485345.patch.8a17a1cd0b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485345#discussion_r2774296228
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rustmailer";
> +    repo = "bichon";
> +    tag = finalAttrs.version;
> +    hash = "sha256-NqZ2QL8cnrLKIjzEG7gcjlL8qX67+LlfCrgQGyteQHs=";
> +    # Bichon insists on running retrieving the Git hash in its build script.
> +    # Instead of patching this out, we simply let it run its check.
> +    leaveDotGit = true;

But unreproducible? maybe patch is better.
