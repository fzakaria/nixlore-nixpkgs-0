From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Fri, 06 Nov 2026 10:57:24 +0000
Message-ID: <481455.rc4491681875@nixpkgs.nixlore.dev>
In-Reply-To: <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4491681875
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    extraArgs = [
> +      "--version-regex"
> +      "v(.+)"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "CalDAV task manager for power users";

```suggestion
  meta = {
    changelog = "https://codeberg.org/trougnouf/cfait/src/tag/v${finalAttrs.version}/CHANGELOG.md"
    description = "CalDAV task manager for power users";
```
Nit: It is good to link to the changelog when it is available.
