From: "Richienb" <Richienb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use production channel
Date: Mon, 31 Aug 2026 23:12:12 +0000
Message-ID: <558549.c5486022202@nixpkgs.nixlore.dev>
In-Reply-To: <558549@nixpkgs.nixlore.dev>
References: <558549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558549#issuecomment-5486022202
X-GitHub-Login: Richienb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that opencode appears to create a seperate database for each "channel", so to migrate sessions after upgrading, it is also necessary to rename the database file in `~/.local/share/opencode` (after making backups!).
