From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starc: 0.8.0 -> 0.8.1
Date: Fri, 06 Mar 2026 12:21:10 +0000
Message-ID: <496214.c4011435496@nixpkgs.nixlore.dev>
In-Reply-To: <496214@nixpkgs.nixlore.dev>
References: <496214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496214#issuecomment-4011435496
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing, this update seems to have regressions in the layout logic while editing. Character and dialogue are progressively indented each line, and very quickly run off the page. Saving and reopening seems to fix it, but it's not usable in this state. Should probably report upstream.
