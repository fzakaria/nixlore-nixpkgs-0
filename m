From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manrope: drop
Date: Sun, 21 Dec 2025 09:17:04 +0000
Message-ID: <472809.rc2637699023@nixpkgs.nixlore.dev>
In-Reply-To: <472809.patch.8a16d070c1c8@nixpkgs.nixlore.dev>
References: <472809@nixpkgs.nixlore.dev> <472809.patch.8a16d070c1c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472809#discussion_r2637699023
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1043,6 +1043,7 @@ mapAliases {
>    mailnagWithPlugins = throw "mailnagWithPlugins has been removed because mailnag has been marked as broken since 2022."; # Added 2025-10-12
>    makeOverridable = warnAlias "'makeOverridable' has been removed from pkgs, use `lib.makeOverridable` instead" lib.makeOverridable; # Added 2025-10-30
>    manaplus = throw "manaplus has been removed, as it was broken"; # Added 2025-08-25
> +  manrope = throw "'manrope' has been removed because its source has been pulled"; # Converted to throw 2025-12-20

```suggestion
  manrope = throw "'manrope' has been removed because its source has been pulled"; # Added 2025-12-20
```

Also for your other PRs
