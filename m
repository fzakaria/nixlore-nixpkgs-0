From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsshub: 0-unstable-2026-04-27 -> 0-unstable-2026-05-05
Date: Thu, 07 May 2026 12:04:26 +0000
Message-ID: <517162.c4396932172@nixpkgs.nixlore.dev>
In-Reply-To: <517162@nixpkgs.nixlore.dev>
References: <517162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517162#issuecomment-4396932172
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PUPPETEER_EXECUTABLE_PATH` is took from another reviewer in the init pr. But I find the real name is `CHROMIUM_EXECUTABLE_PATH`. I have created a pr to fix this.

The playwright doesn't affect this because it is a node dependency, and only chromium is needed out of its world.
