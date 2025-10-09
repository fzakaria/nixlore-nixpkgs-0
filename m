From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare-legacy: drop
Date: Thu, 09 Oct 2025 12:53:35 +0000
Message-ID: <450113.rc2416699746@nixpkgs.nixlore.dev>
In-Reply-To: <450113.patch.b08732c2c943@nixpkgs.nixlore.dev>
References: <450113@nixpkgs.nixlore.dev> <450113.patch.b08732c2c943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450113#discussion_r2416699746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2345,6 +2345,7 @@ mapAliases {
>    rote = throw "rote has been removed due to lack of upstream maintenance"; # Added 2025-09-10
>    rnix-hashes = throw "'rnix-hashes' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
>    rpiboot-unstable = throw "'rpiboot-unstable' has been renamed to/replaced by 'rpiboot'"; # Converted to throw 2024-10-17
> +  rquickshare-legacy = throw "The legacy version depepnds on insecure package libsoup2, please use the main version"; # Added 2025-10-09

```suggestion
  rquickshare-legacy = throw "The legacy version depends on insecure package libsoup2, please use the main version"; # Added 2025-10-09
```
