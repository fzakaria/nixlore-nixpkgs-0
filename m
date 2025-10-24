From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtheora: apply ARMv7 conditionals to all 32-bit ARM
Date: Fri, 24 Oct 2025 06:35:05 +0000
Message-ID: <455107.c3441314872@nixpkgs.nixlore.dev>
In-Reply-To: <455107@nixpkgs.nixlore.dev>
References: <455107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455107#issuecomment-3441314872
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build --expr 'import ./.worktree/libtheora-arm32 { crossSystem = "armv6l-linux"; }' -A libtheora.tests
/nix/store/j9yhg4a39np4h3w6wdgx2mybdmyay1lq-check-pkg-config-libtheora
```
