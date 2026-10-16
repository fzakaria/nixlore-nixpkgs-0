From: "mrjbq7" <mrjbq7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 15:33:38 +0000
Message-ID: <573955.c6218934622@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6218934622
X-GitHub-Login: mrjbq7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There you go! I've added build architecture computation. So, you should be able to build it on any supported architecture now. It is still lacking proper architecture-specific support like libraries, binary wrappers and ld.so caching. But it should give you something to play. I also added x86_32 support including GTK 3.

I do think the arm64 support is pretty solid.  We've been using it for 6 months and have no open issues that we're aware of right now with miscompilation etc.
