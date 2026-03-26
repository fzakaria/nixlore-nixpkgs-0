From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyintelliclima: init at 0.2.2
Date: Thu, 26 Mar 2026 03:44:00 +0000
Message-ID: <502340.r4011231116@nixpkgs.nixlore.dev>
In-Reply-To: <502340@nixpkgs.nixlore.dev>
References: <502340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502340#pullrequestreview-4011231116
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> ```
> AttributeError: module 'homeassistant.components' has no attribute 'intellifire'. Did you mean: 'intelliclima'?
> ```

You need to add `intelliclima = getComponentDeps "intellifire"` to `tests.nix`.
