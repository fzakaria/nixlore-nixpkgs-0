From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] term39: init at 1.5.1
Date: Wed, 13 May 2026 01:22:09 +0000
Message-ID: <496895.rc3230854172@nixpkgs.nixlore.dev>
In-Reply-To: <496895.patch.aca2bae12701@nixpkgs.nixlore.dev>
References: <496895@nixpkgs.nixlore.dev> <496895.patch.aca2bae12701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496895#discussion_r3230854172
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/term39/package.nix b/pkgs/by-name/te/term39/package.nix

```suggestion
  __structuredAttrs = true;
```
Seems like a new check since the PR was last updated is now failing; adding this should fix it.
