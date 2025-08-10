From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flightgear: use forked openscenegraph
Date: Sun, 10 Aug 2025 13:07:40 +0000
Message-ID: <432102.c3172619805@nixpkgs.nixlore.dev>
In-Reply-To: <432102@nixpkgs.nixlore.dev>
References: <432102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432102#issuecomment-3172619805
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say openscenegraph definition is large enough to have its own .nix file, but having all three files in the same directory with only flightgear visible from outside sounds good to me.
