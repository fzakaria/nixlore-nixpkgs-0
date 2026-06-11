From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdash: Remove
Date: Thu, 11 Jun 2026 09:01:45 +0000
Message-ID: <530643.rc3394607722@nixpkgs.nixlore.dev>
In-Reply-To: <530643.patch.62b2e4409182@nixpkgs.nixlore.dev>
References: <530643@nixpkgs.nixlore.dev> <530643.patch.62b2e4409182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530643#discussion_r3394607722
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1069,6 +1069,7 @@ mapAliases {
>    kbibtex = throw "'kbibtex' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
>    kchmviewer = throw "'kchmviewer' has been removed as it was unmaintained upstream since 2022 and depended on qt5 webengine. Consider switching to 'uchmviewer', a fork of 'kchmviewer'."; # Added 2026-02-10
>    kcli = throw "kcli has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-28
> +  kdash = throw "'kdash' has been removed"; # Added 2026-06-11

How about something like this?

```suggestion
  kdash = throw "'kdash' has been removed because upstream tag changes broke the source derivation and trust in future tag stability"; # Added 2026-06-11
```
