From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonds: rename from melonDS
Date: Tue, 10 Feb 2026 00:43:56 +0000
Message-ID: <488477.rc2785234003@nixpkgs.nixlore.dev>
In-Reply-To: <488477.patch.5434fde466de@nixpkgs.nixlore.dev>
References: <488477@nixpkgs.nixlore.dev> <488477.patch.5434fde466de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488477#discussion_r2785234003
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1246,6 +1238,7 @@ mapAliases {
>    mediastreamer-openh264 = throw "'mediastreamer-openh264' has been moved to 'linphonePackages.msopenh264'"; # Added 2025-09-20
>    meilisearch_1_11 = throw "'meilisearch_1_11' has been removed, as it is no longer supported"; # Added 2025-10-03
>    melmatcheq.lv2 = melmatcheq-lv2; # Added 2025-09-27
> +  melonDS = melonds; # Added 2026-02-08

```suggestion
  melonDS = warnAlias "'melonDS' has been renamed to 'melonds' melonds; # Added 2026-02-08
```

It seems to be more common to inform the end user of the alias, as it's going go be dropped eventually.
