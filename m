From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.1.20
Date: Tue, 27 Jan 2026 10:30:07 +0000
Message-ID: <482651.rc2731322592@nixpkgs.nixlore.dev>
In-Reply-To: <482651.rc2731140677@nixpkgs.nixlore.dev>
References: <482651@nixpkgs.nixlore.dev> <482651.rc2731140677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482651#discussion_r2731322592
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/update.sh b/pkgs/by-name/cl/claude-code-bin/update.sh
> @@ -0,0 +1,10 @@
> +#!/usr/bin/env nix
> +#!nix shell --ignore-environment .#cacert .#curl .#bash --command bash

you mean the nix shell shebang?  

You can read up on it in `man nix3-env-shell` -> "Use as a #!-interpreter"
