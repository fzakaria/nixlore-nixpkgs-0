From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: Fix RiscV cross-compile
Date: Mon, 13 Oct 2025 07:25:33 +0000
Message-ID: <447495.c3396195933@nixpkgs.nixlore.dev>
In-Reply-To: <447495@nixpkgs.nixlore.dev>
References: <447495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447495#issuecomment-3396195933
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

those darwin failures above would appear to be unrelated (fails in `configurePhase`, whereas this PR only touches `buildPhase`).
