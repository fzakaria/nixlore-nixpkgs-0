From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kronosnet: override .gitarchivever after fetch
Date: Mon, 30 Nov 2026 02:18:05 +0000
Message-ID: <595301.r6106160406@nixpkgs.nixlore.dev>
In-Reply-To: <595301@nixpkgs.nixlore.dev>
References: <595301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595301#pullrequestreview-6106160406
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

imo we should just remove the offending files with a `postFetch` rather than use the release (this has security implications - see `xz` situation)
