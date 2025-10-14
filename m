From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somatic-sniper: drop
Date: Tue, 14 Oct 2025 20:13:34 +0000
Message-ID: <451893.rc2430328681@nixpkgs.nixlore.dev>
In-Reply-To: <451893.patch.99fa3bef3ffa@nixpkgs.nixlore.dev>
References: <451893@nixpkgs.nixlore.dev> <451893.patch.99fa3bef3ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451893#discussion_r2430328681
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2416,6 +2416,7 @@ mapAliases {
>    snort2 = throw "snort2 has been removed as it is deprecated and unmaintained by upstream. Consider using snort (snort3) package instead."; # 2025-05-21
>    snowman = throw "snowman has been removed as it is unmaintained by upstream"; # 2025-10-12
>    soldat-unstable = opensoldat; # Added 2022-07-02
> +  somatic-sniper = throw "somatic-sniper has been removed as it was archive in 2020 and fails to build."; # Added 2025-10-14

```suggestion
  somatic-sniper = throw "somatic-sniper has been removed as it was archived in 2020 and fails to build."; # Added 2025-10-14
```
