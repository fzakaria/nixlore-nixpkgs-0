From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syrics: drop
Date: Fri, 23 Oct 2026 14:08:23 +0000
Message-ID: <577732.rc4360420102@nixpkgs.nixlore.dev>
In-Reply-To: <577732.patch.a6c66248fc15@nixpkgs.nixlore.dev>
References: <577732@nixpkgs.nixlore.dev> <577732.patch.a6c66248fc15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577732#discussion_r4360420102
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2576,6 +2576,7 @@ mapAliases {
>    syncthingtray-qt6 = throw "'syncthingtray-qt6' has been renamed to/replaced by 'syncthingtray'"; # Converted to throw 2025-10-27
>    syndicate_utils = throw "'syndicate_utils' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
>    synth = throw "'synth' has been removed because it is unmaintained"; # Added 2025-11-15
> +  syrics = throw "'syrics' has been removed because it has been archived upstream"; # Added 2026-10-23

nit:
```suggestion
  syrics = throw "'syrics' has been removed because it has been archived upstream 2026-02-22. Upstream suggests librelyrics as a replacement, which is not yet packaged in nixpkgs."; # Added 2026-10-23
```

Two things:
- upstream has a suggestion for a replacement, we may want to mention that.
- a date on the upstream archival could be nice
