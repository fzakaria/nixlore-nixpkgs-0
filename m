From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backintime-common: Add dependency on fuse3
Date: Sun, 14 Jun 2026 16:48:17 +0000
Message-ID: <531622.rc3409889844@nixpkgs.nixlore.dev>
In-Reply-To: <531622.patch.9ff193b858b6@nixpkgs.nixlore.dev>
References: <531622@nixpkgs.nixlore.dev> <531622.patch.9ff193b858b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531622#discussion_r3409889844
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backintime-common/package.nix b/pkgs/by-name/ba/backintime-common/package.nix

```suggestion
      --replace-fail "'crontab'" "'${lib.getExe' cron "crontab"}'" \
```
