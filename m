From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luastatus: fix build with cmake4
Date: Tue, 04 Nov 2025 17:36:39 +0000
Message-ID: <454511.r3417853403@nixpkgs.nixlore.dev>
In-Reply-To: <454511@nixpkgs.nixlore.dev>
References: <454511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454511#pullrequestreview-3417853403
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hmm, upstream has a fix commit in https://github.com/shdown/luastatus/commit/cbbf8a103cf6893489f425c28d0dd9c34b2c5aff, and imo we should prefer upstream fixes if they are already upstream.
That said: the patch here is trivial and does work, so i see no big issue with doing this.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
