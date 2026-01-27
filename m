From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.1.20
Date: Tue, 27 Jan 2026 07:26:56 +0000
Message-ID: <482651.rc2730621809@nixpkgs.nixlore.dev>
In-Reply-To: <482651.rc2730565070@nixpkgs.nixlore.dev>
References: <482651@nixpkgs.nixlore.dev> <482651.rc2730565070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482651#discussion_r2730621809
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      --set DISABLE_AUTOUPDATER 1 \
> +      --unset DEV \
> +      --prefix PATH : ${
> +        lib.makeBinPath (
> +          [
> +            # claude-code uses [node-tree-kill](https://github.com/pkrumins/node-tree-kill) which requires procps's pgrep(darwin) or ps(linux)
> +            procps
> +          ]

procps came in #478697
