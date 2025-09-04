From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chickenPackages.chickenEggs: update
Date: Thu, 04 Sep 2025 17:08:17 +0000
Message-ID: <439007.c3254646629@nixpkgs.nixlore.dev>
In-Reply-To: <439007@nixpkgs.nixlore.dev>
References: <439007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439007#issuecomment-3254646629
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, but this means that `nix-env -f '<nixpkgs>' -qaP --xml` is broken now? That seems bad and like we should in fact prevent it in CI.
