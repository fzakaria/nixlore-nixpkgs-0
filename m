From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] far2l: fix update script
Date: Tue, 20 Oct 2026 00:18:15 +0000
Message-ID: <576117.c6280278009@nixpkgs.nixlore.dev>
In-Reply-To: <576117@nixpkgs.nixlore.dev>
References: <576117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576117#issuecomment-6280278009
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `"--version-regex=v_(.*)"`:
2.9.0-unstable-2026-09-08 -> 2.9.1-unstable-2026-10-10 (correct)

Tested without the regex:
2.9.0-unstable-2026-09-08 -> _2.9.1-unstable-2026-10-10 (wrong)
