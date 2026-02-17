From: "virlwing" <virlwing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluxer-bin: init at 0.0.8
Date: Tue, 17 Feb 2026 19:28:19 +0000
Message-ID: <490554.c3916681886@nixpkgs.nixlore.dev>
In-Reply-To: <490554@nixpkgs.nixlore.dev>
References: <490554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490554#issuecomment-3916681886
X-GitHub-Login: virlwing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tried out the package and yea it build but like there's no desktop entry

appimageTools.wrapType2 uses the pname to determine the name of the final executable script in /bin

Maybe that's the problem?
