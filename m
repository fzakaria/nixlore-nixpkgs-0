From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Wed, 05 Aug 2026 08:45:42 +0000
Message-ID: <471079.r4862613285@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#pullrequestreview-4862613285
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not sure I understand the purpose of this PR, although I'm not sure why existing Nixpkgs has separate `R` and `rWrapper` either :P.

It seems to me that if setting `R_HOME` and `R_LIBS_SITE` is a generally useful thing to do, then we should just do that in the main `ark` derivation. We already have a `wrapProgram` in there where it could go.
