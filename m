From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: Crashes when opening font panel
Date: Sat, 31 Jan 2026 21:12:20 +0000
Message-ID: <484771.c3829332387@nixpkgs.nixlore.dev>
In-Reply-To: <484771@nixpkgs.nixlore.dev>
References: <484771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484771#issuecomment-3829332387
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was a font that used to be installed, was referred to in the font cache, but did not exist anymore. Clearing the fontcache via `fc-cache -r` fixed the issue.
