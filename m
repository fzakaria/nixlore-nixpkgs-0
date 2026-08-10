From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level: fix package set variants inside NixOS configurations
Date: Mon, 10 Aug 2026 08:24:41 +0000
Message-ID: <550890.c5237720405@nixpkgs.nixlore.dev>
In-Reply-To: <550890@nixpkgs.nixlore.dev>
References: <550890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550890#issuecomment-5237720405
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would favor to merge the revert. Since there are more regressions than this PR fixes. We should build a proper test suite against the known regressions and then trying to re-land it again.
