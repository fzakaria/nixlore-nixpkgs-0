From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mender-artifact: init at 4.2.0
Date: Thu, 12 Feb 2026 14:27:26 +0000
Message-ID: <482741.rc2799201813@nixpkgs.nixlore.dev>
In-Reply-To: <482741.patch.3661a3754177@nixpkgs.nixlore.dev>
References: <482741@nixpkgs.nixlore.dev> <482741.patch.3661a3754177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482741#discussion_r2799201813
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mender-artifact/package.nix b/pkgs/by-name/me/mender-artifact/package.nix

```suggestion
    maintainers = with lib.maintainers; [ skohtv ];
```
I don't like to add an unmaintained package
I'm fine if you want to add me as maintainer, I don't maintain a lot atm
