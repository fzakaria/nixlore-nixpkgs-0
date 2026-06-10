From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: move settings to a separate file
Date: Wed, 10 Jun 2026 20:01:24 +0000
Message-ID: <530490.r4471164107@nixpkgs.nixlore.dev>
In-Reply-To: <530490@nixpkgs.nixlore.dev>
References: <530490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530490#pullrequestreview-4471164107
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

SGTM.

---

FYI I'm also considering dropping nixpkgs-ci's treefmt-nix dependency, in favour of nixpkgs' own `treefmt.withConfig`.

The main blocker has been `treefmt.withConfig`'s lack of a "test" function, but that's now resolved: https://github.com/NixOS/nixpkgs/pull/529783

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
