From: "twassman" <twassman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-unwrapped: 151.0b9 -> 152.0b10
Date: Mon, 29 Jun 2026 23:33:55 +0000
Message-ID: <523181.c4838476899@nixpkgs.nixlore.dev>
In-Reply-To: <523181@nixpkgs.nixlore.dev>
References: <523181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523181#issuecomment-4838476899
X-GitHub-Login: twassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting back to 152.0b10 because 153.0b5 seems to require `cbindgen >= 0.29.4` (#531195); this is now in staging-next (#535855). Could also just target staging-next, but I think unstable really needs an update now, as the package is more than an entire release cycle behind.
