From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Mon, 22 Sep 2025 18:43:04 +0000
Message-ID: <440681.c3320781571@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3320781571
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% nix-build --eval-system x86_64-darwin -A nixVersions.stable.tests
Finished at 20:40:36 after 1s
/nix/store/gvwx2l70n516kjmm99kibp71gpp6rj9c-test-nix-fallback-paths-version-equals-nix-stable
/nix/store/dl4cgi12za00m99d41wljcy15jxdxr0z-nixpkgs-lib-tests-nix-2.31.2
/nix/store/9333q23q2d9q8yhwz4ayywygkn4b4zgw-check-pkg-config-nix
/nix/store/13fgm2hfi21gj0yb8fgjk9wy4bj4mrqw-nix-src-version
```
