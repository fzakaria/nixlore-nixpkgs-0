From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: add desktop entry, set license to unfree
Date: Fri, 15 Aug 2025 21:10:24 +0000
Message-ID: <433015.c3192772364@nixpkgs.nixlore.dev>
In-Reply-To: <433015@nixpkgs.nixlore.dev>
References: <433015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433015#issuecomment-3192772364
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lortane The fact that the EULA doesn't allow distribution is fine, we still abide by it. This is the case for other packages in nixpkgs too.

Anything with an unfree license is not put in the nix cache. Because of this, we download the binaries on the user's computer from the official source ([as done here](https://github.com/lortane/nixpkgs/blob/e3ee153e74cc889d3da5c456af38382340a178b5/pkgs/by-name/vi/vital/package.nix#L30-L35)) every time the package is installed; keeping us from redistributing it. You can re-open if you want.
