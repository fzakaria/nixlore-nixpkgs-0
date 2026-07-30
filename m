From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hqplayer-desktop: drop
Date: Thu, 30 Jul 2026 20:08:30 +0000
Message-ID: <520980.rc3685913396@nixpkgs.nixlore.dev>
In-Reply-To: <520980.patch.7cbe64f85a52@nixpkgs.nixlore.dev>
References: <520980@nixpkgs.nixlore.dev> <520980.patch.7cbe64f85a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520980#discussion_r3685913396
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

```suggestion
  hqplayer-desktop = throw "'hqplayer-desktop' has been removed due to lack of maintenance"; # Added 2026-05-16
```

`throw "'hplayer-desktop'` → `throw "'hqplayer-desktop'`
