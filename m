From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-utils
Date: Tue, 05 May 2026 12:24:27 +0000
Message-ID: <516765.c4379166257@nixpkgs.nixlore.dev>
In-Reply-To: <516765@nixpkgs.nixlore.dev>
References: <516765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516765#issuecomment-4379166257
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jackrosenberg you referenced staging 25.11 but i outlined staging (not staging-next) and 26.05 above. The same failure occurs on other machines. also it fails for aarch64-linux too

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-1053-gcp`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `not found`
```
