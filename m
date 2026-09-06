From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: visidata
Date: Sun, 06 Sep 2026 13:46:54 +0000
Message-ID: <559848.c5559639856@nixpkgs.nixlore.dev>
In-Reply-To: <559848@nixpkgs.nixlore.dev>
References: <559848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559848#issuecomment-5559639856
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can presumably jut copy the stuff found via XDG_* to a location relative to a new $HOME, but if it seems likely that the upstream accepts this behaviour as-is, I think we can just apply the patch locally. Presumably XDG_CACH_HOME is a typo, although only in the comment, hopefully there are no typos in the code copies of variable names…
