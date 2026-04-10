From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] podman-desktop: 1.23.1 -> 1.26.2
Date: Fri, 10 Apr 2026 22:54:39 +0000
Message-ID: <508520.c4227223015@nixpkgs.nixlore.dev>
In-Reply-To: <508520@nixpkgs.nixlore.dev>
References: <508520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508520#issuecomment-4227223015
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll need to backport the first patch in the series here to pin nodejs version used by fetcher to the one that the package refers: https://github.com/NixOS/nixpkgs/pull/508777
