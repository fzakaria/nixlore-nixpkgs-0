From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: Xwayland does not work correctly, works in 25.05
Date: Tue, 13 Jan 2026 20:42:35 +0000
Message-ID: <467636.c3746485516@nixpkgs.nixlore.dev>
In-Reply-To: <467636@nixpkgs.nixlore.dev>
References: <467636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467636#issuecomment-3746485516
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tom-ricci

I can't test the command right now, but you should be able to do this:

`nix run github:jys1670/nixpkgs/jetbrains-jdk-env-fix#jetbrains.ide-key`, where `ide-key` is the IDE you want to run
