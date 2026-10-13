From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 13 Oct 2026 06:33:09 +0000
Message-ID: <571580.rc4255445399@nixpkgs.nixlore.dev>
In-Reply-To: <571580.rc4251931096@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.rc4251931096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4255445399
X-GitHub-Login: 81reap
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

I can't reply to the other comment but I've updated this to callout that `osxkeychain` can be disabled
