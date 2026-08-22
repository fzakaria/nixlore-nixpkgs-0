From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-glancer: init at 0.3.0
Date: Sat, 22 Aug 2026 19:02:37 +0000
Message-ID: <555434.rc3836782374@nixpkgs.nixlore.dev>
In-Reply-To: <555434.patch.21b6282d98bd@nixpkgs.nixlore.dev>
References: <555434@nixpkgs.nixlore.dev> <555434.patch.21b6282d98bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555434#discussion_r3836782374
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-glancer/package.nix b/pkgs/by-name/ru/rust-glancer/package.nix

```suggestion
    license =
      with lib.licenses;
      OR
      [
        mit
        asl20
      ];
```
