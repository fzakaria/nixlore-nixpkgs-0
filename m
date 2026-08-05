From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.distutils: use standard zlib
Date: Wed, 05 Aug 2026 15:57:19 +0000
Message-ID: <536823.c5194117565@nixpkgs.nixlore.dev>
In-Reply-To: <536823@nixpkgs.nixlore.dev>
References: <536823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536823#issuecomment-5194117565
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha the discrepancy on Darwin is because `doCheck` is disabled on Darwin and thus this change to `checkInputs` is irrelevant there.

Anything else blocking this?
