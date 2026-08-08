From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace misuses of lib.optional{,s} with lib.optionalString
Date: Sat, 08 Aug 2026 02:25:00 +0000
Message-ID: <550348.c5224067828@nixpkgs.nixlore.dev>
In-Reply-To: <550348@nixpkgs.nixlore.dev>
References: <550348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550348#issuecomment-5224067828
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixosTest` for `dashy-ui` specifically triggers the optional changed, so that's at least one down :)
