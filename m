From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicost-digikey-api-v4: init 0.1.3
Date: Fri, 13 Mar 2026 18:05:16 +0000
Message-ID: <497933.c4057020299@nixpkgs.nixlore.dev>
In-Reply-To: <497933@nixpkgs.nixlore.dev>
References: <497933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497933#issuecomment-4057020299
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I buildet this package against `PythonPackages314`. Consequently, I can only guarantee its functionality for this interface. I understand your point. I simply don’t want to make any claims that I haven’t verified myself.

`nixpkgs-review` builds it against both 3.13 and 3.14 so you're safe using `python3Packages`. (It's a good habit to build against both.)
