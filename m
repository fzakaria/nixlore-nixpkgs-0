From: "tomalexander" <tomalexander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amd-debug-tools: init at 0.2.8
Date: Fri, 19 Sep 2025 00:58:34 +0000
Message-ID: <436966.rc2361457385@nixpkgs.nixlore.dev>
In-Reply-To: <436966.rc2352096409@nixpkgs.nixlore.dev>
References: <436966@nixpkgs.nixlore.dev> <436966.rc2352096409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436966#discussion_r2361457385
X-GitHub-Login: tomalexander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amd-debug-tools/package.nix b/pkgs/by-name/am/amd-debug-tools/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      --replace-fail ', "setuptools-git-versioning>=2.0,<3"' ""
> +  '';
> +
> +  pythonImportsCheck = [ "amd_debug" ];
> +
> +  meta = {
> +    description = "Debug tools for AMD zen systems";
> +    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/superm1/amd-debug-tools.git/";

Added
