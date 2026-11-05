From: "Naved124" <Naved124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voiceio: init at 1.15.2
Date: Thu, 05 Nov 2026 08:49:02 +0000
Message-ID: <583494.c6653734135@nixpkgs.nixlore.dev>
In-Reply-To: <583494@nixpkgs.nixlore.dev>
References: <583494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583494#issuecomment-6653734135
X-GitHub-Login: Naved124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Couple of things:

- `meta.maintainers` is empty. New packages need a maintainer, so please add yourself to `maintainer-list.nix` in a separate commit.
- The PR says this was never built with Nix. Can you build it and check that `voiceio` actually runs? Also, since this is a bounty, will you be sticking around to maintain it?

Minor: `finalAttrs` over `rec`, `wheel` can be dropped from `build-system`, and the description could be shorter, e.g. "Offline voice dictation for Linux".
