From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] mattermost, mattermostLatest: 10.11.15 / 11.5.3 -> 10.11.17 / 11.7.0
Date: Sat, 16 May 2026 09:20:45 +0000
Message-ID: <520738.c4466443015@nixpkgs.nixlore.dev>
In-Reply-To: <520738@nixpkgs.nixlore.dev>
References: <520738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520738#issuecomment-4466443015
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I don't really want to push forward past 10.11.15 on second thought, because 10.11.16 is where they added two incompatible migrations that cause upgrades to fail, and they screwed up the versioning on top of it. I'm glad I wrote those tests now. We'll see what upstream says.
