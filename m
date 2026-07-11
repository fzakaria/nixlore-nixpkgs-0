From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] fetchFromGitProvider: init from fetchFromGitHub's implementation
Date: Sat, 11 Jul 2026 17:05:41 +0000
Message-ID: <531707.c4947946773@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707#issuecomment-4947946773
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going under this PR's direction essentially meas abandoning the possible dynamic switch PR #462034 intended to offer. Without such functionality, we might inherently need to preserve the custom `src.override` overrider for all source packages constructed with `fetchFromGitHub`-derived build helpers (instead of uniting under `<pkg>.overrideAttrs`).

Nevertheless, it sounds like a practical way to go given the 14% additional heap size and evaluation time during tree-wide evaluation introduced in PR #462034.
