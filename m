From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeldoc: init at 0.5.22
Date: Sun, 30 Nov 2025 08:43:39 +0000
Message-ID: <466475.rc2573516061@nixpkgs.nixlore.dev>
In-Reply-To: <466475.rc2573364509@nixpkgs.nixlore.dev>
References: <466475@nixpkgs.nixlore.dev> <466475.rc2573364509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466475#discussion_r2573516061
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

Because `python3Packages.hyperscan` only supports x86_64 architecture.
I added comment.

https://github.com/NixOS/nixpkgs/blob/ad70f6b3e7fe9b4945071617787feb4251657e66/pkgs/development/python-modules/hyperscan/default.nix#L60-L63

> Hyperscan is a high performance regular expression matching library from Intel that runs on x86 platforms ...
> https://www.intel.com/content/www/us/en/developer/articles/technical/introduction-to-hyperscan.html
