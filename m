From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spi-tools: init at 1.0.2
Date: Sun, 16 Nov 2025 02:58:37 +0000
Message-ID: <462036.rc2531030036@nixpkgs.nixlore.dev>
In-Reply-To: <462036.patch.8c92c5d6d889@nixpkgs.nixlore.dev>
References: <462036@nixpkgs.nixlore.dev> <462036.patch.8c92c5d6d889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462036#discussion_r2531030036
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spi-tools/package.nix b/pkgs/by-name/sp/spi-tools/package.nix

```suggestion
    platforms = lib.platforms.linux;
```
