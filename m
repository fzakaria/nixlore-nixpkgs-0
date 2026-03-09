From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] zammad: 6.5.2 -> 7.0.0
Date: Mon, 09 Mar 2026 03:23:45 +0000
Message-ID: <497766.rc2902996485@nixpkgs.nixlore.dev>
In-Reply-To: <497766.patch.362a8b9c9799@nixpkgs.nixlore.dev>
References: <497766@nixpkgs.nixlore.dev> <497766.patch.362a8b9c9799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497766#discussion_r2902996485
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix

```suggestion
    ruby = ruby_3_4;
```

This should probably also be also adjusted on master to `ruby = ruby` but it seems fine for now.
(Note that `inerhit ruby_3_4` wasn't producing the desired result.)
