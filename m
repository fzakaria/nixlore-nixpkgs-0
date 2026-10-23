From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-server: init at 2.75.0
Date: Fri, 23 Oct 2026 11:30:48 +0000
Message-ID: <567499.rc4359045343@nixpkgs.nixlore.dev>
In-Reply-To: <567499.patch.00614ea89dfe@nixpkgs.nixlore.dev>
References: <567499@nixpkgs.nixlore.dev> <567499.patch.00614ea89dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567499#discussion_r4359045343
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-server/package.nix b/pkgs/by-name/ze/zennotes-server/package.nix

```diff 
- changelog = "https://github.com/ZenNotes/znserver/releases/tag/v${finalAttrs.src.tag}";
+ changelog = "https://github.com/ZenNotes/znserver/releases/tag/${finalAttrs.src.tag}";
```
