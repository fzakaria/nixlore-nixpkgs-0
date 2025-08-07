From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Thu, 07 Aug 2025 17:50:16 +0000
Message-ID: <428430.c3165184728@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3165184728
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that `dontAddStaticConfigureFlags = true` doesn't help, thus the "precedence issue" was not the problem. I think it's related to `NIX_CFLAGS_LINK` itself as mentioned above.

But yeah.. this just means that `postgresql`'s build system is just not going to work well with `pkgsStatic` and we had just been lucky to have it work for a year...
