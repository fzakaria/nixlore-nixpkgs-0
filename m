From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix handling of fallback URLs
Date: Fri, 19 Dec 2025 08:22:12 +0000
Message-ID: <470643.rc2634157818@nixpkgs.nixlore.dev>
In-Reply-To: <470643.rc2617401278@nixpkgs.nixlore.dev>
References: <470643@nixpkgs.nixlore.dev> <470643.rc2617401278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470643#discussion_r2634157818
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh

Ah, I found the mistake in my test-case. It's not exactly the same behavior as above, but yes only the first element is replaced with the other first element.
