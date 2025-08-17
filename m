From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Sun, 17 Aug 2025 18:51:11 +0000
Message-ID: <431450.c3194583807@nixpkgs.nixlore.dev>
In-Reply-To: <431450@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#issuecomment-3194583807
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs manual hint taken, because if it's not documented, it doesn't exist.
I've added a Modules section towards the bottom, after Build Helpers, but before Development.
I couldn't put them near the Module System docs, because that's in `lib` near the start, and I feel this should come after the bulk of package/packaging docs.

I don't want to commit scope creep, but I could add `modules.generic.meta-maintainers` to the flake as well?
