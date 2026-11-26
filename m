From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cloup: 3.1.0 -> 4.0.0
Date: Thu, 26 Nov 2026 23:06:14 +0000
Message-ID: <592082.c7205256503@nixpkgs.nixlore.dev>
In-Reply-To: <592082@nixpkgs.nixlore.dev>
References: <592082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592082#issuecomment-7205256503
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #592185 merged, `librelane` builds with this PR. I tested it locally on x86_64-linux with `nixpkgs-review pr 588993 --include-pr 592185 --include-pr 592082`: `or-tools`, `openroad` (including their test suites), `cloup` and `librelane` all built. Report: #588993.
