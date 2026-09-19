From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd,wpa_supplicant: 2.11 -> 2.12
Date: Sat, 19 Sep 2026 04:26:05 +0000
Message-ID: <561106.rc4052203043@nixpkgs.nixlore.dev>
In-Reply-To: <561106.patch.6b31d9bd1a8c@nixpkgs.nixlore.dev>
References: <561106@nixpkgs.nixlore.dev> <561106.patch.6b31d9bd1a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561106#discussion_r4052203043
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hostapd/package.nix b/pkgs/by-name/ho/hostapd/package.nix

```suggestion
  strictDeps = true;
  enableParallelBuilding = true;
```
