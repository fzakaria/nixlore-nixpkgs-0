From: "josephschmitt" <josephschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pj: init at 1.11.0
Date: Tue, 10 Feb 2026 02:54:01 +0000
Message-ID: <488434.c3875031095@nixpkgs.nixlore.dev>
In-Reply-To: <488434@nixpkgs.nixlore.dev>
References: <488434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488434#issuecomment-3875031095
X-GitHub-Login: josephschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark  Thanks for running the review. The linux builds look good, but re: the darwin failures, the logs show a `fixed-output derivations must not reference store paths` error related to `fetchFromGitHub` and `gnumake-4.4.1` — I've been hitting the same thing locally. It doesn't seem specific to this package but I'm not sure of the best way to address it. Is this a known issue with the current `fetchurl` / `structuredAttrs` setup on darwin, or is there something I should be doing differently in my package definition?
