From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 20:25:02 +0000
Message-ID: <487045.c3865268836@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3865268836
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a nixos module in `steam-millennium.nix`that adds `programs.steam.millennium.enable`. If enabled then programs.steam.package is set to an overridden version of `pkgs.steam`. this in and of itself works, however this means that any package set by the user will just be discarded. This is obviously not something we can do, so I'm thinking of going with @DrymarchonShaun's Approach. However before I commit to that approach, I wanted to ask if that is even okay? Or is it the same issue as before with the steam module?
