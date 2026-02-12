From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diun: init at 4.31.0
Date: Thu, 12 Feb 2026 11:13:02 +0000
Message-ID: <480935.rc2798274285@nixpkgs.nixlore.dev>
In-Reply-To: <480935.patch.f6f584bf3060@nixpkgs.nixlore.dev>
References: <480935@nixpkgs.nixlore.dev> <480935.patch.f6f584bf3060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480935#discussion_r2798274285
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diun/package.nix b/pkgs/by-name/di/diun/package.nix

```suggestion
buildGoModule (finalAttrs: {
```
(nitpick) It's recommendet to use `finalAttrs` instead of `rec` from now on (#315337).
