From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.shtab: 1.9.2 -> 1.11.0
Date: Thu, 10 Dec 2026 02:14:11 +0000
Message-ID: <553026.c7572581822@nixpkgs.nixlore.dev>
In-Reply-To: <553026@nixpkgs.nixlore.dev>
References: <553026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553026#issuecomment-7572581822
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we consider reverting the fish dep? Looks like tests still build without it and it would save fish from being a mass rebuild. fish has 54 deps without shtab.
