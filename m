From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeldoc: init at 0.5.22
Date: Sun, 30 Nov 2025 05:22:47 +0000
Message-ID: <466475.rc2573364509@nixpkgs.nixlore.dev>
In-Reply-To: <466475.patch.f68c665bfbad@nixpkgs.nixlore.dev>
References: <466475@nixpkgs.nixlore.dev> <466475.patch.f68c665bfbad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466475#discussion_r2573364509
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babeldoc/package.nix b/pkgs/by-name/ba/babeldoc/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  pythonImportsCheck = [ "babeldoc" ];
> +
> +  meta = {
> +    description = "Yet Another Document Translator";
> +    homepage = "https://github.com/funstory-ai/BabelDOC";
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"

Why so restrictive? I don't see any non-Python code in the repo, so any restrictive `platforms` should be specified by dependencies.
