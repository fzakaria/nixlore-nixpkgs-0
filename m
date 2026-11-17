From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 17 Nov 2026 09:55:35 +0000
Message-ID: <571580.rc4597922273@nixpkgs.nixlore.dev>
In-Reply-To: <571580.r5936296651@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.r5936296651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4597922273
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -61,6 +61,13 @@
> [...]
>  
> +- `git` on Darwin now reads {file}`/etc/gitconfig` and {file}`/etc/gitattributes`, follwing how Linux and Apple's {command}`/usr/bin/git`. Before, it read only the {file}`gitconfig` in its own store path and ignored {file}`/etc`. The macOS keychain stays the default credential helper; to turn it off, reset the helper list in {file}`/etc/gitconfig` or {file}`~/.gitconfig`:
> +
> +  ```ini
> +  [credential]
> +    helper =
> +  ```
> +

This change is now in the wrong file, and needs to be in a 27.05 release note.
