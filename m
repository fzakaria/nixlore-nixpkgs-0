From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default to `__structuredAttrs = true`
Date: Thu, 13 Aug 2026 03:34:46 +0000
Message-ID: <543976.c5275632605@nixpkgs.nixlore.dev>
In-Reply-To: <543976@nixpkgs.nixlore.dev>
References: <543976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543976#issuecomment-5275632605
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this warrant a release note?

Probably, given it affects a builder which may be used outside of nixpkgs and could otherwise unexpectedly (sometimes) break builds?
