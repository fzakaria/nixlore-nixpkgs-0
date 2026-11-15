From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Sun, 15 Nov 2026 14:12:40 +0000
Message-ID: <577286.c6895763384@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-6895763384
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 2.3.9:
- the sounds are CC BY 4.0 now, thanks to the Sable team for relicensing them so quickly. The license is `AND [ agpl3Plus cc-by-40 ]`
- the removal notice on `sable-unwrapped` was wrong: Sable 2 dropped the automatic migration from Sable 1 in 2.3.0, so it now says users need to sign in again, and the dead link to the migration notes is gone
- small fixes: the description, and a comment in all-packages.nix on how `sable-next` wraps the frontend

Correction to my earlier comment: `hideUsernamePasswordFields` does still work in v2's config.json.

@fugidev @twoneis @bartoostveen could you take another look when you have time?

Drafted with AI assistance (Claude Code), reviewed by me.
