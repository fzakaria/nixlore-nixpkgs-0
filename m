From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hifiscan: drop
Date: Sat, 22 Aug 2026 19:07:42 +0000
Message-ID: <555352.rc3836791917@nixpkgs.nixlore.dev>
In-Reply-To: <555352.patch.b7346b2df032@nixpkgs.nixlore.dev>
References: <555352@nixpkgs.nixlore.dev> <555352.patch.b7346b2df032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555352#discussion_r3836791917
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1107,6 +1107,7 @@ mapAliases {
>    hiawatha = throw "hiawatha has been removed, since it is no longer actively supported upstream, nor well maintained in nixpkgs"; # Added 2025-09-10
>    hibernate = throw "hibernate has been removed due to lack of maintenance"; # Added 2025-09-10
>    hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # Added 2025-08-20
> +  hifiscan = throw "'hifiscan' has been removed due to archived upstream."; # Added 2026-08-22

```suggestion
  hifiscan = throw "'hifiscan' has been removed due to being archived upstream."; # Added 2026-08-22
```
