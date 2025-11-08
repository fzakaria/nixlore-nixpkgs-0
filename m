From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Sat, 08 Nov 2025 15:16:37 +0000
Message-ID: <459543.c3506626813@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#issuecomment-3506626813
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be further improved by making the metadata output-specific.

Might seem somewhat uncomfortable at first because we can't keep the didactic simplifications of something like _store path = derivation = package_, but supporting the _actual_ Nix data model is important for this feature to work well.

I've played around with it a bit. Feel free to incorporate
- https://github.com/NixOS/nixpkgs/pull/459780

(probably needs work for check meta)
