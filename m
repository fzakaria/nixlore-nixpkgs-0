From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tabnine: drop
Date: Sat, 03 Oct 2026 11:48:55 +0000
Message-ID: <569768.rc4173018788@nixpkgs.nixlore.dev>
In-Reply-To: <569768.patch.6a90ff0f14e5@nixpkgs.nixlore.dev>
References: <569768@nixpkgs.nixlore.dev> <569768.patch.6a90ff0f14e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569768#discussion_r4173018788
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2523,6 +2523,7 @@ mapAliases {
>    synth = throw "'synth' has been removed because it is unmaintained"; # Added 2025-11-15
>    system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
>    t1lib = throw "'t1lib' has been removed as it was broken and unmaintained upstream."; # Added 2025-06-11
> +  tabnine = throw "'skeu' has been removed as its source is unavailable"; # Added 2026-10-03

```suggestion
  tabnine = throw "'tabnine' has been removed as its source is unavailable"; # Added 2026-10-03
```
My review comment is limited to this singular aspect.
