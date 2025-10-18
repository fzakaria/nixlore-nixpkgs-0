From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] crystal_1_18: init at 1.18.2
Date: Sat, 18 Oct 2025 16:46:22 +0000
Message-ID: <453209.c3418647340@nixpkgs.nixlore.dev>
In-Reply-To: <453209@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209#issuecomment-3418647340
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures in ameba and blahaj seem to be errors in the test cases themselves. They expect specific ANSI sequences for colourization, but that has changed a little bit in 1.18.
The builds themselves should be fine, though.

The failure in invidious looks like a regression in 1.18 (tracked in https://github.com/crystal-lang/crystal/issues/16230).

The latter should be fixed shortly with a new patch release (1.18.2), but the former two require changes in the upstream projects to be released, or fixing/disabling the failing specs.
