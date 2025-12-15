From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix handling of fallback URLs
Date: Mon, 15 Dec 2025 09:03:35 +0000
Message-ID: <470643.rc2618557418@nixpkgs.nixlore.dev>
In-Reply-To: <470643.rc2617401278@nixpkgs.nixlore.dev>
References: <470643@nixpkgs.nixlore.dev> <470643.rc2617401278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470643#discussion_r2618557418
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh

Since spaces are invalid in URLs, this should be OK in practice, right?
