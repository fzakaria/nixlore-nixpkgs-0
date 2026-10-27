From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter332: drop
Date: Tue, 27 Oct 2026 06:45:11 +0000
Message-ID: <579541.rc4385831983@nixpkgs.nixlore.dev>
In-Reply-To: <579541.patch.ce7564750b36@nixpkgs.nixlore.dev>
References: <579541@nixpkgs.nixlore.dev> <579541.patch.ce7564750b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579541#discussion_r4385831983
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -924,6 +924,7 @@ mapAliases {
>    flutter324 = throw "flutter324 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-10-28
>    flutter326 = throw "flutter326 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-06-08
>    flutter327 = throw "flutter327 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-10-28
> +  flutter332 = throw "flutter332 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2026-10-27

Three packages still depend on `flutter332`, and this PR removes them as well. So I don't think this is a convincing justification for dropping it.
