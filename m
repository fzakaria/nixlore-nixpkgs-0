From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.54.1 -> 1.54.3
Date: Mon, 15 Dec 2025 14:46:35 +0000
Message-ID: <470299.c3656038654@nixpkgs.nixlore.dev>
In-Reply-To: <470299@nixpkgs.nixlore.dev>
References: <470299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470299#issuecomment-3656038654
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this update urgent?  I ask because python3Packages.python-dbusmock is now broken on master.  Changing it is a mass rebuild, unless we do it conditionally, which I'd prefer to avoid.  The easier way would be to revert this, and reapply it on staging after merging https://github.com/NixOS/nixpkgs/pull/471043.
