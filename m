From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: mark broken because it will be removed
Date: Tue, 27 Oct 2026 18:27:06 +0000
Message-ID: <545066.c6450297578@nixpkgs.nixlore.dev>
In-Reply-To: <545066@nixpkgs.nixlore.dev>
References: <545066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545066#issuecomment-6450297578
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `meta.problems.broken` because that gives an evaluation error whereas `meta.problems.removal` only prints a warning and cannot be used in Nixpkgs due to CI issues.
