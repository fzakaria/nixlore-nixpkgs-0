From: "mcpar-land" <mcpar-land@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Tue, 13 Jan 2026 16:20:14 +0000
Message-ID: <478865.c3745227611@nixpkgs.nixlore.dev>
In-Reply-To: <478865@nixpkgs.nixlore.dev>
References: <478865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478865#issuecomment-3745227611
X-GitHub-Login: mcpar-land
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- added `copyDesktopItems`
- there don't appear to be any mime types that the application opens, it does its own file management(!)
- copied SVG directly for icon
- not sure how to test any Wayland behaviors. The Wayland flags I copied directly from Obsidian to be safe. I will remove them - if they end up being important, I'll add them back!
