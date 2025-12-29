From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mistral-vibe: init at 1.3.3
Date: Mon, 29 Dec 2025 11:11:09 +0000
Message-ID: <474854.rc2650740411@nixpkgs.nixlore.dev>
In-Reply-To: <474854.patch.1ca9a2595cec@nixpkgs.nixlore.dev>
References: <474854@nixpkgs.nixlore.dev> <474854.patch.1ca9a2595cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474854#discussion_r2650740411
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-speedups/default.nix b/pkgs/development/python-modules/textual-speedups/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  pythonImportsCheck = [ "textual_speedups" ];
> +
> +  # No tests
> +  doCheck = false;
> +
> +  meta = {
> +    description = "";

add description
