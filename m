From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] incus: 6.23.0 -> 7.0.0; incus-lts: 6.0.6-unstable-2026-03-27 -> 7.0.0
Date: Sat, 02 May 2026 12:56:19 +0000
Message-ID: <515853.rc3176647185@nixpkgs.nixlore.dev>
In-Reply-To: <515853.patch.65cda367f69f@nixpkgs.nixlore.dev>
References: <515853@nixpkgs.nixlore.dev> <515853.patch.65cda367f69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515853#discussion_r3176647185
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -77,6 +77,10 @@ let
>      ++ lib.optionals (lib.versionAtLeast cfg.package.version "6.11.0") [

```suggestion
skopeo
umoci
```

Though sort the list afterwards please.

We can use this as opportunity to clean up most (all?) version conditionals. These only exist to gate the difference between LTS and latest.
