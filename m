From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: remove nixosTests
Date: Fri, 19 Dec 2025 17:30:07 +0000
Message-ID: <470182.r3599460252@nixpkgs.nixlore.dev>
In-Reply-To: <470182@nixpkgs.nixlore.dev>
References: <470182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470182#pullrequestreview-3599460252
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This isn't why the package rebuilds. It's because every NixOS system includes it in its closure.
