From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add rfeltis
Date: Sat, 18 Oct 2025 22:14:38 +0000
Message-ID: <453318.rc2442635467@nixpkgs.nixlore.dev>
In-Reply-To: <453318.patch.2d49a379b03a@nixpkgs.nixlore.dev>
References: <453318@nixpkgs.nixlore.dev> <453318.patch.2d49a379b03a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453318#discussion_r2442635467
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix

```suggestion
    hash = lib.fakeHash;
```
Make sure to update this to hash of the new version and check if any other changes are needed:
https://github.com/jeffvli/feishin/compare/v0.12.6...v0.21.2
