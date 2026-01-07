From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] pkgsMusl.which: fix build
Date: Wed, 07 Jan 2026 02:08:48 +0000
Message-ID: <477577.r3633114552@nixpkgs.nixlore.dev>
In-Reply-To: <477577@nixpkgs.nixlore.dev>
References: <477577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477577#pullrequestreview-3633114552
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream declined to apply this patch for a specific reason, see https://lists.gnu.org/archive/html/which-bugs/2025-04/msg00003.html.

This needs to be gated behind `lib.optionals stdenv.hostPlatform.isMusl`.
