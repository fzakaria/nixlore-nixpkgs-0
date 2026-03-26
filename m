From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: fix wrapping lua package binaries
Date: Thu, 26 Mar 2026 15:54:15 +0000
Message-ID: <503777.r4015413434@nixpkgs.nixlore.dev>
In-Reply-To: <503777@nixpkgs.nixlore.dev>
References: <503777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503777#pullrequestreview-4015413434
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should do `--replace-quiet` or `--replace-warn` instead of `--replace` 

or check if substitution makes sense before attempting.
