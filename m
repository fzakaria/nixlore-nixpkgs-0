From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwdsphinx: init at 2.0.3
Date: Tue, 02 Sep 2025 17:15:15 +0000
Message-ID: <437378.rc2316704173@nixpkgs.nixlore.dev>
In-Reply-To: <437378.rc2316689129@nixpkgs.nixlore.dev>
References: <437378@nixpkgs.nixlore.dev> <437378.rc2316689129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437378#discussion_r2316704173
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwdsphinx/package.nix b/pkgs/by-name/pw/pwdsphinx/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  meta = {
> +    description = "Native backend for web-extensions for Sphinx-based password storage";
> +    homepage = "https://www.ctrlc.hu/~stef/blog/posts/sphinx.html";
> +    downloadPage = "https://github.com/stef/pwdsphinx";
> +    changelog = "https://github.com/stef/pwdsphinx/releases/tag/v${version}";
> +    teams = [ lib.teams.ngi ];
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "sphinx";

Yes. It doesn't have that functionality.
