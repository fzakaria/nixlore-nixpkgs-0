From: "jmmv" <jmmv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Mon, 16 Feb 2026 22:55:39 +0000
Message-ID: <487983.rc2814298097@nixpkgs.nixlore.dev>
In-Reply-To: <487983.rc2794143015@nixpkgs.nixlore.dev>
References: <487983@nixpkgs.nixlore.dev> <487983.rc2794143015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983#discussion_r2814298097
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

Oh, this was about outputsToInstall, not outputs. I suppose this should be removed because it's the default. Done.
