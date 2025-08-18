From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `pkgsStatic` composable by not overriding all of hostPlatform
Date: Mon, 18 Aug 2025 17:35:43 +0000
Message-ID: <434771.c3197832835@nixpkgs.nixlore.dev>
In-Reply-To: <434771@nixpkgs.nixlore.dev>
References: <434771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434771#issuecomment-3197832835
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I do want to fix the lack of input vs. output separation in platform definitions that would make this kind of operation possible to do in a way that makes sense. (I just think the package variant sets are a dubious interface to begin with.)

Unfortunately it is hard.
