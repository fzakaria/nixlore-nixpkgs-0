From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: reduce test compilation resource usage
Date: Sun, 13 Sep 2026 12:30:59 +0000
Message-ID: <560081.c5653274938@nixpkgs.nixlore.dev>
In-Reply-To: <560081@nixpkgs.nixlore.dev>
References: <560081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560081#issuecomment-5653274938
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarcelCoding but the gains aren't as dramatic anymore with release optimization turned off. It costs 39 minutes to run which adds approx 50% build time to the package. I think while usually I would want test and build to have similar configurations, I'd prefer having a much faster checkPhase
