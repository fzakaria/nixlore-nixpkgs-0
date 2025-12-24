From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 2.7.0 -> 2.8.0
Date: Wed, 24 Dec 2025 03:54:42 +0000
Message-ID: <473757.r3609848211@nixpkgs.nixlore.dev>
In-Reply-To: <473757@nixpkgs.nixlore.dev>
References: <473757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473757#pullrequestreview-3609848211
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this version introduces build-time `nix-*` dependencies in libnixf, that's why it fails to build.
