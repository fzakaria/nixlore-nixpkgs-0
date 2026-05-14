From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: Fix biggest/smallest supported int comment
Date: Thu, 14 May 2026 10:22:28 +0000
Message-ID: <519853.c4449801169@nixpkgs.nixlore.dev>
In-Reply-To: <519853@nixpkgs.nixlore.dev>
References: <519853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519853#issuecomment-4449801169
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki, the parser isn't really acting weird BTW, it's just that Nix doesn't have negative literals. So it parses unary negation applied to a positive literal and that happens to have a smaller bound. (Not a fan of the design choice but there is a logic to it.)
