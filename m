From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] fetchPnpmDeps: fix eval when overriding nodejs-slim with just nodejs_*
Date: Mon, 09 Nov 2026 18:18:38 +0000
Message-ID: <585412.c6747887181@nixpkgs.nixlore.dev>
In-Reply-To: <585412@nixpkgs.nixlore.dev>
References: <585412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585412#issuecomment-6747887181
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this backwards compatibility is getting messier and messier (dropping fetcherVersion 3 would've massively simplified things). Thankfully we don't have to maintain 26.05 for *much* longer, so I think these hotfixes are not that bad.
I wouldn't have liked it if it was on unstable.
