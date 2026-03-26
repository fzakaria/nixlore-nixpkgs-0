From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: fix wrapping lua package binaries
Date: Thu, 26 Mar 2026 16:27:22 +0000
Message-ID: <503777.c4136402529@nixpkgs.nixlore.dev>
In-Reply-To: <503777@nixpkgs.nixlore.dev>
References: <503777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503777#issuecomment-4136402529
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should do `--replace-quiet` or `--replace-warn` instead of `--replace`
> 
> or check if substitution makes sense before attempting.

I'll go with `--replace-quiet` for now - I don't think it should be a warning, as there's no expectation according to the LuaRocks RockSpec specifiaction for the `bin` to contain the path to a Lua interpreter (it could just be a simple shell script).
