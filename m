From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 20:51:10 +0000
Message-ID: <487045.c3865417822@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3865417822
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

true. I'll keep `pkgs.millennium` just if anyone wants to use it in some other way and I'll add another `pkgs.steam-millennium`
I would like to only have `pkgs.steam-millennium` and have millennium itself be a passthru, however since i will be using `steam.override(prev: {} )` I can't do that if im not missing anything?
