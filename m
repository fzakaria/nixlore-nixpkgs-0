From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd,wpa_supplicant: 2.11 -> 2.12
Date: Sat, 19 Sep 2026 04:26:26 +0000
Message-ID: <561106.rc4052203885@nixpkgs.nixlore.dev>
In-Reply-To: <561106.patch.44f1e91538d0@nixpkgs.nixlore.dev>
References: <561106@nixpkgs.nixlore.dev> <561106.patch.44f1e91538d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561106#discussion_r4052203885
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpa_supplicant/package.nix b/pkgs/by-name/wp/wpa_supplicant/package.nix

```suggestion
  strictDeps = true;
  __structuredAttrs = true;
  enableParallelBuilding = true;
```
