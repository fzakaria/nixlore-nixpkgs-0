From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passepartout: init at 3.12.2
Date: Fri, 26 Jun 2026 00:37:30 +0000
Message-ID: <520151.rc3478497843@nixpkgs.nixlore.dev>
In-Reply-To: <520151.patch.20f3df673ae4@nixpkgs.nixlore.dev>
References: <520151@nixpkgs.nixlore.dev> <520151.patch.20f3df673ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520151#discussion_r3478497843
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passepartout/package.nix b/pkgs/by-name/pa/passepartout/package.nix

```suggestion
    changelog = "https://github.com/partout-io/passepartout/blob/v${finalAttrs.version}/CHANGELOG.txt";
```
Upstream wipe/update `CHANGELOG.txt` on new versions
