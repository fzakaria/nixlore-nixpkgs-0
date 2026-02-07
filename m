From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 20:58:16 +0000
Message-ID: <487045.c3865439516@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3865439516
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I understand your question?

`pkgs.millennium` could just be for packaging millennium, and then have `pkgs.steam-with-millennium` as the package overriding steam with `steam.override`, so if someone wants to use any of the millennium resources directly for some reason they can use `pkgs.millennium`?

is that what you are asking?
