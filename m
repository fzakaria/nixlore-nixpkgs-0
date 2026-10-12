From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.3.160 -> 4.3.176
Date: Mon, 12 Oct 2026 10:29:59 +0000
Message-ID: <573116.c6122443498@nixpkgs.nixlore.dev>
In-Reply-To: <573116@nixpkgs.nixlore.dev>
References: <573116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573116#issuecomment-6122443498
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, sorry, I wasn't aware of that utility! Maybe it'd be good to have a line about not manually opening PRs like this and instead using nixpkgs-update directly in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md. My agent had read that doc but didn't choose to use nixpkgs-update, so it might be one useful place to be able control its behavior.

By the way, I do see https://nixpkgs-update-logs.nixos.org/beeper/2026-10-09.log tried to update to .173 but it's not in master, I guess maybe because https://github.com/NixOS/nixpkgs/pull/561494 wasn't merged yet to fix whatever issue was going on there, so maybe the updater will work now for .173.
