From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plover: provide `wrapPloverExes` and `withPlugins`
Date: Thu, 06 Aug 2026 14:31:21 +0000
Message-ID: <518828.c5206077577@nixpkgs.nixlore.dev>
In-Reply-To: <518828@nixpkgs.nixlore.dev>
References: <518828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518828#issuecomment-5206077577
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does it make sense to avoid wrapping by rebuilding?

It doesn't seem to take significant time to build on my machine. If it was even 20-30 seconds it might give me some pause, but it seems that the build is pretty darn fast. I think it makes sense to avoid the wrapper because it means we don't have to maintain a custom one-off wrapper which takes significantly more code than the alternative.
