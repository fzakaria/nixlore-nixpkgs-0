From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows: eval and build
Date: Tue, 26 Aug 2025 18:02:00 +0000
Message-ID: <437193.r3156738218@nixpkgs.nixlore.dev>
In-Reply-To: <437193@nixpkgs.nixlore.dev>
References: <437193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437193#pullrequestreview-3156738218
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

"build" is certainly wrong. These will also be only *minimally* evaluated, only up to `meta.available` & co, but better than nothing I guess.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
