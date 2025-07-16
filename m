From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/php: drop unused `moreutils` dependency
Date: Wed, 16 Jul 2025 14:35:13 +0000
Message-ID: <425760.c3078888417@nixpkgs.nixlore.dev>
In-Reply-To: <425760@nixpkgs.nixlore.dev>
References: <425760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425760#issuecomment-3078888417
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build went fine but nixpkgs-review failed with many messages like

```
pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/rgjy2wrp9dqqip7vpag4pg3xiqsqfkqm-pixelfed-0.12.5/vendor/nikic/php-parser/lib/PhpParser/BuilderHelpers.php' and `/nix/store/ym856h6x8zfsgxglbkcd47dxslziqzia-agorakit-1.11/vendor/nikic/php-parser/lib/PhpParser/BuilderHelpers.php'
pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/rgjy2wrp9dqqip7vpag4pg3xiqsqfkqm-pixelfed-0.12.5/vendor/nikic/php-parser/lib/PhpParser/NodeVisitorAbstract.php' and `/nix/store/ym856h6x8zfsgxglbkcd47dxslziqzia-agorakit-1.11/vendor/nikic/php-parser/lib/PhpParser/NodeVisitorAbstract.php'
pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/rgjy2wrp9dqqip7vpag4pg3xiqsqfkqm-pixelfed-0.12.5/vendor/nikic/php-parser/lib/PhpParser/NodeAbstract.php' and `/nix/store/ym856h6x8zfsgxglbkcd47dxslziqzia-agorakit-1.11/vendor/nikic/php-parser/lib/PhpParser/NodeAbstract.php'
```
