From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uiprotect: remove unused dependencies
Date: Mon, 16 Feb 2026 09:52:00 +0000
Message-ID: <490908.c3907487167@nixpkgs.nixlore.dev>
In-Reply-To: <490908@nixpkgs.nixlore.dev>
References: <490908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490908#issuecomment-3907487167
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we drop the aioshutil package?

Why not. It's not used anywhere else. As it's upstream is still active reintroducing it would be as simple as revert the commit.
