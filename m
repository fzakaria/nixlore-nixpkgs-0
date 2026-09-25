From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci-cli: use go_1_27
Date: Fri, 25 Sep 2026 19:49:38 +0000
Message-ID: <566859.rc4108087169@nixpkgs.nixlore.dev>
In-Reply-To: <566859.patch.d0cb4ec4a214@nixpkgs.nixlore.dev>
References: <566859@nixpkgs.nixlore.dev> <566859.patch.d0cb4ec4a214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566859#discussion_r4108087169
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix

```suggestion
buildGo127Module (finalAttrs: {
```
