From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] ci/default: adjustments for removal of Nix 2.3
Date: Tue, 12 Aug 2025 10:39:43 +0000
Message-ID: <433053.c3178775495@nixpkgs.nixlore.dev>
In-Reply-To: <433053@nixpkgs.nixlore.dev>
References: <433053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433053#issuecomment-3178775495
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why, yet, but the "check cherry picks" job always gets cancelled. Mid-job. Never seen that before. What's concerning: The required status checks still seem to succeed.

Will have to investigate whether that happens elsewhere, too, or just in this PR...
