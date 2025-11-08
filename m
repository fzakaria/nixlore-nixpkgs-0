From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: drop
Date: Sat, 08 Nov 2025 17:23:31 +0000
Message-ID: <459727.rc2507029328@nixpkgs.nixlore.dev>
In-Reply-To: <459727.patch.850e8a2b0561@nixpkgs.nixlore.dev>
References: <459727@nixpkgs.nixlore.dev> <459727.patch.850e8a2b0561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459727#discussion_r2507029328
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -751,6 +751,7 @@ mapAliases {
>    kbibtex = throw "'kbibtex' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
>    kcli = throw "kcli has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-28
>    keepkey_agent = throw "'keepkey_agent' has been renamed to/replaced by 'keepkey-agent'"; # Converted to throw 2025-10-27
> +  keydb = throw "'keydb' has been removed as it was broken, vulnerable, and unmaintained upstream"; # Converted to throw 2025-11-08

```suggestion
  keydb = throw "'keydb' has been removed as it was broken, vulnerable, and unmaintained upstream"; # Added 2025-11-08
```
