From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pumpkin: init at 0-unstable-2026-03-05
Date: Thu, 23 Apr 2026 18:49:47 +0000
Message-ID: <512627.rc3133062890@nixpkgs.nixlore.dev>
In-Reply-To: <512627.patch.ccaab80168aa@nixpkgs.nixlore.dev>
References: <512627@nixpkgs.nixlore.dev> <512627.patch.ccaab80168aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512627#discussion_r3133062890
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix

version string must start with a digit, and, if no tags are present, it should be a zero: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
```suggestion
  version = "0-unstable-2026-03-05";
```
