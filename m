From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cloup: 3.1.0 -> 4.0.0
Date: Mon, 23 Nov 2026 14:45:38 +0000
Message-ID: <592082.c7104492744@nixpkgs.nixlore.dev>
In-Reply-To: <592082@nixpkgs.nixlore.dev>
References: <592082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592082#issuecomment-7104492744
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The librelane part looks good: everything librelane uses from cloup (`command`, `group`, `option`, `argument`, `Option`, `Path`, `pass_context`, `constraints.mutually_exclusive`, `typing.Decorator`) still exists in 4.0.0. I'll approve once the PR targets `staging`.
