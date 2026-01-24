From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {sigrok-cli, libsigrok, pulseview, libsigrok-sipeed}: bump version, init libsigrok fork
Date: Sat, 24 Jan 2026 10:12:45 +0000
Message-ID: <483165.r3701211366@nixpkgs.nixlore.dev>
In-Reply-To: <483165@nixpkgs.nixlore.dev>
References: <483165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483165#pullrequestreview-3701211366
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this change of upstream makes sense to do since it isn't even a fork with any kind of maintenance goals (except adding drivers for a device its authors are developing). It should rather be a separate package, e.g. `libsigrok-sipeed` for now.
