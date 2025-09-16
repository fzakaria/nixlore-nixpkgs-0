From: "TigerGorilla2" <TigerGorilla2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amd-debug-tools: init at 0.2.8
Date: Tue, 16 Sep 2025 11:28:00 +0000
Message-ID: <436966.rc2352096409@nixpkgs.nixlore.dev>
In-Reply-To: <436966.patch.8cf912739c6f@nixpkgs.nixlore.dev>
References: <436966@nixpkgs.nixlore.dev> <436966.patch.8cf912739c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436966#discussion_r2352096409
X-GitHub-Login: TigerGorilla2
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

On my pull I also had this:
> `changelog = "https://git.kernel.org/pub/scm/linux/kernel/git/superm1/amd-debug-tools.git/tag/?h=${version}";`
