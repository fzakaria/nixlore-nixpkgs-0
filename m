From: "LordXerus" <LordXerus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assetripper: opening files not possible
Date: Wed, 28 Jan 2026 16:42:33 +0000
Message-ID: <484171.c3812427620@nixpkgs.nixlore.dev>
In-Reply-To: <484171@nixpkgs.nixlore.dev>
References: <484171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484171#issuecomment-3812427620
X-GitHub-Login: LordXerus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it temporarily by symlinking `/bin/bash` to nixos bash which iirc resides at `/run/current-system/sw/bin/bash`

Just gotta remind my self to delete it when the fix drops lol
