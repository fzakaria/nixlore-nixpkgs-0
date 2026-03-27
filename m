From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vessel: migrate to by-name, use multilib, modernize
Date: Fri, 27 Mar 2026 05:22:11 +0000
Message-ID: <500560.rc2999046357@nixpkgs.nixlore.dev>
In-Reply-To: <500560.patch.b51d5cb76049@nixpkgs.nixlore.dev>
References: <500560@nixpkgs.nixlore.dev> <500560.patch.b51d5cb76049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500560#discussion_r2999046357
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vessel/package.nix b/pkgs/by-name/ve/vessel/package.nix

Nit: The `https` version of the website exists and works, it might be worth including in this update.
```suggestion
    homepage = "https://www.strangeloopgames.com";
```
