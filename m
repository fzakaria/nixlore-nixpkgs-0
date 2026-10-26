From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zen-browser: init at 1.23.4b
Date: Mon, 26 Oct 2026 03:31:38 +0000
Message-ID: <578360.c6407598192@nixpkgs.nixlore.dev>
In-Reply-To: <578360@nixpkgs.nixlore.dev>
References: <578360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578360#issuecomment-6407598192
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @0x4bs3nt if you have an update script and are listed as a maintainer then you can do this [#576954 (comment)](https://github.com/NixOS/nixpkgs/pull/576954#issuecomment-6389698074)

See https://github.com/NixOS/nixpkgs/pull/578360#issuecomment-6386365351

A dedicated committer is needed because the update bot usually takes 11 to 13 days to retry a package. Browsers are updated very frequently: the ones I maintain have at least a weekly release, and sometimes multiple releases in a single week.

If you rely solely on the update bot, depending on the timing, you will end up skipping multiple releases. You also have to factor in the time it takes for a merged PR to actually reach the stable/unstable channel (roughly 3 days).
