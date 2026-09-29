From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zammad: 7.1.3 -> 7.2.2
Date: Tue, 29 Sep 2026 14:27:01 +0000
Message-ID: <568263.rc4134622040@nixpkgs.nixlore.dev>
In-Reply-To: <568263.patch.0b911d26442f@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev> <568263.patch.0b911d26442f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263#discussion_r4134622040
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix

The changelog logic does not work for `.0` releases like the current `7.2.0`, URLs:

```
https://zammad.com/en/product/releases/7-2
https://zammad.com/en/product/releases/7-1-3
```

Also there's these:

```
https://zammad.com/en/product/releases/7-1-1-7-0-3
https://zammad.com/en/product/releases/zammad-7-1
```
