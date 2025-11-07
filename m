From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: 0.51.1 -> 0.52.0
Date: Fri, 07 Nov 2025 19:04:07 +0000
Message-ID: <459517.c3504343738@nixpkgs.nixlore.dev>
In-Reply-To: <459517@nixpkgs.nixlore.dev>
References: <459517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459517#issuecomment-3504343738
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, we're still using meson for the Nixpkgs derivation. There was an oversight and `version.h` installs one directory higher in the root.

I'll try and fix it asap so that a patch can be added until 0.52.1. Alternatively, we could transition to the cmake build.
