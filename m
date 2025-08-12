From: "anicolao" <anicolao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pihole-ftl: deletion service creates corrupt sqlite database
Date: Tue, 12 Aug 2025 06:40:21 +0000
Message-ID: <431856.c3177910463@nixpkgs.nixlore.dev>
In-Reply-To: <431856@nixpkgs.nixlore.dev>
References: <431856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431856#issuecomment-3177910463
X-GitHub-Login: anicolao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, patching the deleter script works. There is something wrong with my config where I can't use your code as written because `config` isn't in scope, but I just hardcoded the path to test. I will try to find some time tomorrow to concatenate and simplify my nix flake that builds the SD image to upload a complete reproducible example. The steps to use it would be to build the SD image and flash it to a microSD card and then boot the pi, so it's a bit of a slow cycle to test.

(Edit: Also I meant to say no need to apologize, I know your commit is brand new and it was relatively easy to figure out what was going wrong!)
