From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tests/prometheus-exporters: migrate to nspawn
Date: Mon, 15 Jun 2026 08:59:02 +0000
Message-ID: <531599.rc3412230386@nixpkgs.nixlore.dev>
In-Reply-To: <531599.patch.8522bee21abf@nixpkgs.nixlore.dev>
References: <531599@nixpkgs.nixlore.dev> <531599.patch.8522bee21abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531599#discussion_r3412230386
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1955,6 +1955,7 @@ mapAliases {
>    ryujinx = throw "'ryujinx' has been replaced by 'ryubing' as the new upstream"; # Added 2025-07-30
>    ryujinx-greemdev = throw "'ryujinx-greemdev' has been renamed to/replaced by 'ryubing'"; # Converted to throw 2025-10-27
>    scantailor = throw "'scantailor' has been renamed to/replaced by 'scantailor-advanced'"; # Converted to throw 2025-10-27
> +  scaphandra = throw "'scaphandra' was broken with no upstream progress since February 2025"; # Added 2026-06-14

@mweinelt I found this PR looking into a build failure in `mqtt-exporter` (thanks for fixing it), had a look at the change and I believe there is a typo here:
```suggestion
  scaphandre = throw "'scaphandre' was broken with no upstream progress since February 2025"; # Added 2026-06-14
```
