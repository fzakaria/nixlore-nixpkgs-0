From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.json-tricks: fix pandas 3 compatibility
Date: Thu, 26 Nov 2026 10:45:15 +0000
Message-ID: <591468.c7189790511@nixpkgs.nixlore.dev>
In-Reply-To: <591468@nixpkgs.nixlore.dev>
References: <591468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591468#issuecomment-7189790511
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream fix PR also has a code change: https://github.com/mverleg/pyjson_tricks/pull/113/changes

I'm not familiar enough with pandas to know if this is something required for pandas 3 compatibility. If it is, consider applying the patch for this PR instead.
