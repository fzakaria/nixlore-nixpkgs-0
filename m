From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.2.630 -> 4.2.653
Date: Tue, 31 Mar 2026 22:45:11 +0000
Message-ID: <501296.rc3018839494@nixpkgs.nixlore.dev>
In-Reply-To: <501296.patch.387d254f7735@nixpkgs.nixlore.dev>
References: <501296@nixpkgs.nixlore.dev> <501296.patch.387d254f7735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501296#discussion_r3018839494
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix

```suggestion
      sed -i '$ a\.subview-prefs-about > div:nth-child(2) {display: none;}' $out/resources/app/build/renderer/*.css
```
