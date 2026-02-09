From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixel2svg: fix build, modernise, move to by-name
Date: Mon, 09 Feb 2026 18:31:35 +0000
Message-ID: <487923.rc2783999315@nixpkgs.nixlore.dev>
In-Reply-To: <487923.patch.06aed2f08e96@nixpkgs.nixlore.dev>
References: <487923@nixpkgs.nixlore.dev> <487923.patch.06aed2f08e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487923#discussion_r2783999315
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixel2svg/package.nix b/pkgs/by-name/pi/pixel2svg/package.nix

```suggestion
  pyproject = true;
```
and use `build-system`
