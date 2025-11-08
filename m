From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: using withPlugins fails update on new caddy version
Date: Sat, 08 Nov 2025 19:12:14 +0000
Message-ID: <450289.c3506811293@nixpkgs.nixlore.dev>
In-Reply-To: <450289@nixpkgs.nixlore.dev>
References: <450289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450289#issuecomment-3506811293
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my counter argument is that, even if you are "only" updating the vendor hash, that still counts as a hash change in the source file

merging both hashes into one (i mean specifically for caddy with plugins) doesn't really hurt much... (in some sense better? 1 hash changes vs 2)
