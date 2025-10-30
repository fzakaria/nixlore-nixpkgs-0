From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: do not export lib functions from pkgs
Date: Thu, 30 Oct 2025 13:18:14 +0000
Message-ID: <455775.c3467955148@nixpkgs.nixlore.dev>
In-Reply-To: <455775@nixpkgs.nixlore.dev>
References: <455775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455775#issuecomment-3467955148
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw in case you didn't know, you can also run CI's eval locally with `nix-build ci -A eval.singleSystem`. This will allow you to iterate faster on those Eval errors.
