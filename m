From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Mon, 12 Oct 2026 20:11:51 +0000
Message-ID: <571580.rc4251931096@nixpkgs.nixlore.dev>
In-Reply-To: <571580.r5495371386@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.r5495371386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4251931096
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -63,13 +63,6 @@
> [...]
>  
> -  As a result, git on Darwin no longer stores credentials in the macOS keychain unless you configure it. Users can edit {file}`/etc/gitconfig` or {file}`~/.gitconfig`:
> -
> -  ```ini
> -  [credential]
> -    helper = osxkeychain
> -  ```
> -

Per the other thread, this shouldn't be removed as the breaking change still exists in the package. It's worth mentioning that people who are using the NixOS git module shouldn't notice a change in behaviour, but it's still a breaking change for everyone else.
