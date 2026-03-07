From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] mercury: move to by-name
Date: Sat, 07 Mar 2026 17:08:15 +0000
Message-ID: <497152.c4016942854@nixpkgs.nixlore.dev>
In-Reply-To: <497152@nixpkgs.nixlore.dev>
References: <497152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497152#issuecomment-4016942854
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would break `mercury.override { jdk_headless = ...; }`, right?

I know some people regard this as a non-backportable change. (I personally don't consider the names of input packages that a package takes a stable interface, but others do.)
