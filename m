From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Sat, 18 Jul 2026 02:59:28 +0000
Message-ID: <542443.c5009630129@nixpkgs.nixlore.dev>
In-Reply-To: <542443@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#issuecomment-5009630129
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's annoying to have a dependency (`libfaketime`) just for a setup hook. Perhaps the better way would be to generate the checksums using `runCommand`, tests would only fail if they are run across midnight.

This would account for (possible but unlikely) semantic changes in `kalamine`, but would not be *hard* data.
