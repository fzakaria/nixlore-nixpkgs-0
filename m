From: "jmmv" <jmmv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Thu, 12 Feb 2026 03:57:39 +0000
Message-ID: <487983.rc2796651331@nixpkgs.nixlore.dev>
In-Reply-To: <487983.rc2794143015@nixpkgs.nixlore.dev>
References: <487983@nixpkgs.nixlore.dev> <487983.rc2794143015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983#discussion_r2796651331
X-GitHub-Login: jmmv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shtk/package.nix b/pkgs/by-name/sh/shtk/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.jmmv ];
> +    platforms = lib.platforms.unix;
> +    mainProgram = "shtk";
> +    outputsToInstall = [
> +      "out"
> +      "man"
> +    ];

I don't understand what you mean. This package installs manpages, and I had to do this to put them in a separate package (per other examples in nixpkgs). Why shouldn't I add this snippet?
