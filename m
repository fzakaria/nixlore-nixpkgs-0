From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deno: cleanups, potential infrequent build failure fix
Date: Mon, 04 May 2026 10:31:55 +0000
Message-ID: <516229.c4370315939@nixpkgs.nixlore.dev>
In-Reply-To: <516229@nixpkgs.nixlore.dev>
References: <516229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516229#issuecomment-4370315939
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrngh, this doesn't fix at least some of the failures I wanted to prevent: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/25308556360/job/74189928289#step:6:641

Nonetheless, these hardening disable flags are IMO helpful, as they avoid compiler warnings on redefined variables and upstream already sets these to some sensible value.
