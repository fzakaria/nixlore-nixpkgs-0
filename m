From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Tue, 22 Sep 2026 18:00:11 +0000
Message-ID: <469112.c5781417172@nixpkgs.nixlore.dev>
In-Reply-To: <469112@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#issuecomment-5781417172
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, crossing over from https://github.com/NixOS/nixpkgs/issues/565714 . This has effectively reverted https://github.com/NixOS/nixpkgs/commit/916b3f3bbea4efa5acdbfdc605d62b9eb4dfb2b5 which intentionally allowed for parameter expansion, so that disks could be retrieved dynamically. Could we not have used a `# shellcheck disable=SC2016` on the specific line instead?
