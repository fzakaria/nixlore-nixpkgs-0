From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maplibre-native: init at 0-unstable-2026-07-13
Date: Sat, 21 Nov 2026 02:04:15 +0000
Message-ID: <590987.c7055609295@nixpkgs.nixlore.dev>
In-Reply-To: <590987@nixpkgs.nixlore.dev>
References: <590987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590987#issuecomment-7055609295
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream took the route of more elegant cleanups, so I couldn't `fetchpatch2` them anways. As such, there is no reason for this to wait --- we'll vendor a patch optimizing for small size rather than elegance, and link those PRs merely as evidence that the quick-and-dirty vendored patch is to be temporary.
