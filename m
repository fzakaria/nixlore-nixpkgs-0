From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: 9.5.1 -> 9.7.1
Date: Sun, 30 Aug 2026 15:09:48 +0000
Message-ID: <557979.c5469480469@nixpkgs.nixlore.dev>
In-Reply-To: <557979@nixpkgs.nixlore.dev>
References: <557979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557979#issuecomment-5469480469
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately you need to run the update script for the newly failing packages (e.g. `$(nix-build -A pkl-lsp.mitmCache.updateScript)`)
