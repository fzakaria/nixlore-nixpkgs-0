From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-unwrapped: migrate from fastfetch.minimal
Date: Thu, 30 Jul 2026 12:54:15 +0000
Message-ID: <531869.c5131069823@nixpkgs.nixlore.dev>
In-Reply-To: <531869@nixpkgs.nixlore.dev>
References: <531869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531869#issuecomment-5131069823
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How the hell is this acceptable?
I already complained about efl in fastfetch in https://github.com/NixOS/nixpkgs/pull/519824#issuecomment-4668798279 due to gtk2 and closure size.
With this PR, `enlightenmentSupport = false` does not actually remove the dependency on efl at all anymore.
