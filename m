From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] croc: 11.1.0 -> 11.5.2
Date: Sun, 13 Sep 2026 17:22:43 +0000
Message-ID: <562700.rc4000299293@nixpkgs.nixlore.dev>
In-Reply-To: <562700.patch.ed9be804fbb2@nixpkgs.nixlore.dev>
References: <562700@nixpkgs.nixlore.dev> <562700.patch.ed9be804fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562700#discussion_r4000299293
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix

```suggestion

  # The root package's interrupt tests start a local relay, which needs to bind
  # a port inside the Darwin sandbox.
  __darwinAllowLocalNetworking = true;

  passthru = {
```
