From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Thu, 17 Jul 2025 21:31:44 +0000
Message-ID: <426211.c3085555936@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3085555936
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but I mean what would it do? Create an environment variable called `env`? Since we're hoping to turn structured attributes on by default at some point and you can always `env.env = ...;`, maybe we should just mandate it be an attribute set always. But I don't want to block a fix of a simple regression so this is purely a drive-by comment.
