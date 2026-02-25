From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-next-25.11] python3Packages.exceptiongroup: fix build on staging
Date: Wed, 25 Feb 2026 02:45:02 +0000
Message-ID: <490309.c3956381074@nixpkgs.nixlore.dev>
In-Reply-To: <490309@nixpkgs.nixlore.dev>
References: <490309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490309#issuecomment-3956381074
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python31{3,4}Packages.exceptiongroup fails on staging-next-25.11, and succeeds (on aarch64-linux) at HEAD (along with python312Packages.exceptiongroup).
