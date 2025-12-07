From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeldoc: init at 0.5.22
Date: Sun, 07 Dec 2025 01:16:19 +0000
Message-ID: <466475.rc2595764874@nixpkgs.nixlore.dev>
In-Reply-To: <466475.rc2573364509@nixpkgs.nixlore.dev>
References: <466475@nixpkgs.nixlore.dev> <466475.rc2573364509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466475#discussion_r2595764874
X-GitHub-Login: ryota2357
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

Removed it. Thank you!
