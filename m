From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Sat, 18 Jul 2026 02:42:40 +0000
Message-ID: <542443.c5009558132@nixpkgs.nixlore.dev>
In-Reply-To: <542443@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#issuecomment-5009558132
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not necessarily unfortunately... this is a reproducible builds issue and is common. `rg 1970-01-01` for some common strategies to mitigate this. if you can override the time stamp, it might help
