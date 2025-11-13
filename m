From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: using withPlugins fails update on new caddy version
Date: Thu, 13 Nov 2025 15:56:16 +0000
Message-ID: <450289.c3528478759@nixpkgs.nixlore.dev>
In-Reply-To: <450289@nixpkgs.nixlore.dev>
References: <450289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450289#issuecomment-3528478759
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current approach means extra work for the user every time nixpkgs updates coredns, and it can mask unexpected changes to the plugin source.

I'm not sure it's practical to fix, though. I spent many hours yesterday trying to fix this problem for coredns (which has a similar plugin model), and ultimately gave up. Perhaps somebody with a better understanding of the Go module system would succeed.
