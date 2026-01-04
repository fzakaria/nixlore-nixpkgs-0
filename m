From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 04 Jan 2026 09:05:13 +0000
Message-ID: <476644.c3707888948@nixpkgs.nixlore.dev>
In-Reply-To: <476644@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#issuecomment-3707888948
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed fava-portfolio-return test issue by using importlib import mode for pytest. 
Seems to be working as expected, but not sure if its correct way to handle this in nixpkgs, my python knowledge is fairly limited in this case.
