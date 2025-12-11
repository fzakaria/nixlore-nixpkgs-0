From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Thu, 11 Dec 2025 05:19:47 +0000
Message-ID: <465130.c3640169620@nixpkgs.nixlore.dev>
In-Reply-To: <465130@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#issuecomment-3640169620
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that's a bug! https://github.com/GothenburgBitFactory/bugwarrior/pull/1159 I went ahead and moved importlib-metadata to dependencies.

I also reverted the move out of the python package set because I realized that plugins actually need to be able to import bugwarrior. There aren't any worth packaging at this point but bugwarrior isn't inherently a leaf package after all. Sorry for the extra review this caused.
