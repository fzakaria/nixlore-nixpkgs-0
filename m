From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.66.2 -> 0.66.3
Date: Sun, 08 Nov 2026 08:08:24 +0000
Message-ID: <584848.rc4505516502@nixpkgs.nixlore.dev>
In-Reply-To: <584848.patch.51c8c07a031b@nixpkgs.nixlore.dev>
References: <584848@nixpkgs.nixlore.dev> <584848.patch.51c8c07a031b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584848#discussion_r4505516502
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix

```suggestion
    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
```
