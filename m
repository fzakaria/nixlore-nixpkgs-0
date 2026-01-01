From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogdns: drop
Date: Thu, 01 Jan 2026 09:57:58 +0000
Message-ID: <475657.rc2656233296@nixpkgs.nixlore.dev>
In-Reply-To: <475657.patch.2acfa0a50a81@nixpkgs.nixlore.dev>
References: <475657@nixpkgs.nixlore.dev> <475657.patch.2acfa0a50a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475657#discussion_r2656233296
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -533,6 +532,7 @@ mapAliases {
>    docker_26 = throw "'docker_26' has been removed because it has been unmaintained since February 2025. Use docker_28 or newer instead."; # Added 2025-06-21
>    docker_27 = throw "'docker_27' has been removed because it has been unmaintained since May 2025. Use docker_28 or newer instead."; # Added 2025-06-15
>    dockerfile-language-server-nodejs = warnAlias "'dockerfile-language-server-nodejs' has been renamed to 'dockerfile-language-server'" dockerfile-language-server; # Added 2025-09-12
> +  dogdns = throw "'dogdns' has been removed as it is unmaintained upstream and vendors insecure dependencies"; # Added 2025-12-31

```suggestion
  dogdns = throw "'dogdns' has been removed as it is unmaintained upstream and vendors insecure dependencies. Consider switching to 'doggo', a similar tool."; # Added 2025-12-31
```
