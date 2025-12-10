From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix inputDerivation in case of __structuredAttrs
Date: Wed, 10 Dec 2025 17:22:07 +0000
Message-ID: <469652.c3638157760@nixpkgs.nixlore.dev>
In-Reply-To: <469652@nixpkgs.nixlore.dev>
References: <469652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469652#issuecomment-3638157760
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would also be nice if this could get back-ported to 25.11.

Since 25.11, `separateDebugInfo = true;` and setting `{dis,}allowed{References,Requisites}` **requires** `__structuredAttrs = true;`.

Which makes this bug much more likely to happen. (or at least, that's why we ran into it in `nix`)
