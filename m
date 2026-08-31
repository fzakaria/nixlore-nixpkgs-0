From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixception, nixceptionHook: init at v0.5.0
Date: Mon, 31 Aug 2026 17:17:31 +0000
Message-ID: <558150.c5481874720@nixpkgs.nixlore.dev>
In-Reply-To: <558150@nixpkgs.nixlore.dev>
References: <558150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558150#issuecomment-5481874720
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir All things considered, I think it makes sense to merge _before_ the nixcon talk. This would make it much easier for ppl to test the reccStdenv from #558364, having support from the binary cache.

Also, the tool does not work well outside of nixpkgs, and remains clumsy to use. And I might need some iteration to get everything right.
