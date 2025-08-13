From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.templateflow: 24.2.2 -> 25.0.1
Date: Wed, 13 Aug 2025 19:00:19 +0000
Message-ID: <433446.r3117307216@nixpkgs.nixlore.dev>
In-Reply-To: <433446@nixpkgs.nixlore.dev>
References: <433446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433446#pullrequestreview-3117307216
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM - Darwin build has not finished yet but that's unlikely to detect any breakage since the tests don't run for this package due to network access reasons.

Also feel free to update pythonOlder "3.7" -> "3.9" or remove.

Reviewed-by: bcdarwin <bcdarwin@users.noreply.github.com>
