From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bs-manager: 1.5.6 -> 1.6.0
Date: Fri, 04 Sep 2026 17:45:35 +0000
Message-ID: <556190.rc3936552082@nixpkgs.nixlore.dev>
In-Reply-To: <556190.patch.027549061d05@nixpkgs.nixlore.dev>
References: <556190@nixpkgs.nixlore.dev> <556190.patch.027549061d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556190#discussion_r3936552082
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix

while we're here, can we pass through the URLs from protocol handlers so that one-click installation of maps/playlists/etc. works?
```suggestion
      exec = "bs-manager %U";
```
