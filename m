From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Tue, 06 Jan 2026 09:23:38 +0000
Message-ID: <437306.c3713874159@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3713874159
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case you're not getting rid of the variants, you are changing which one is the default.

No, I'm also getting rid of every use of `lsprotocol_2025` within `python3Packages`. That's exactly what the docs says should never have been there.

> I think we need to revise the docs, it's not 100% accurate describing what the problem is

The second quote describes precisely what is not allowed (and is the rule that this PR violated). Feel free to add a better explanation of *why* it's not allowed.
