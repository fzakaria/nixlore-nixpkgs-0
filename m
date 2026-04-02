From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tuya-device-sharing-sdk: 0.2.8 -> 0.2.9
Date: Thu, 02 Apr 2026 16:31:02 +0000
Message-ID: <505933.c4179040781@nixpkgs.nixlore.dev>
In-Reply-To: <505933@nixpkgs.nixlore.dev>
References: <505933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505933#issuecomment-4179040781
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aciceri it was downgraded for Home Assistant compatibility. If the Home Assistant tests are passing, I'd consider this good to upgrade.

If they're not, I've been told the best this to do is to put these sorts of PRs in draft, and add it to https://github.com/orgs/NixOS/projects/79?query=sort%3Aupdated-desc+is%3Aopen under the "Waiting for next release" column (though I don't actually have permissions to do that myself).
