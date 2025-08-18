From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix systemdLibs dependency
Date: Mon, 18 Aug 2025 11:23:10 +0000
Message-ID: <433749.c3196247441@nixpkgs.nixlore.dev>
In-Reply-To: <433749@nixpkgs.nixlore.dev>
References: <433749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433749#issuecomment-3196247441
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub actually has more than two states (pass/fail), they have neutral, cancelled, skipped etc., too. The problem is, that these can't be set from inside a job - it's only possible to set them via API, when posting status checks manually (as OfBorg does).
