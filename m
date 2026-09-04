From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Fri, 04 Sep 2026 19:13:44 +0000
Message-ID: <547255.rc3937198138@nixpkgs.nixlore.dev>
In-Reply-To: <547255.patch.d3961a35fa90@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev> <547255.patch.d3961a35fa90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#discussion_r3937198138
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jagex-launcher/package.nix b/pkgs/by-name/ja/jagex-launcher/package.nix

```suggestion
  src = fetchurl {
    url = "https://rs-launcher-updates.runescape.com/production/linux/x64/releases/${version}/jagex-launcher-beta-linux-x86_64.AppImage";
    hash = "sha256-JOSt564lBOSitSBnV307s2D8McMlzvOVz2Q8jVy91F8=";
  };
```
