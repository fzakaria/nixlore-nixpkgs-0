From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: switch-to-configuration logs are swallowed when running inside nixos-upgrade.service
Date: Fri, 10 Apr 2026 16:13:44 +0000
Message-ID: <508623.c4225146059@nixpkgs.nixlore.dev>
In-Reply-To: <508623@nixpkgs.nixlore.dev>
References: <508623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508623#issuecomment-4225146059
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we could instead pass a pipe to the `switch-to-configuration` call and have `nixos-rebuild-ng` copy from the pipe to its own stdout/stderr so the logs end up in the right place.

I think what's 'the right place' might be up for discussion ;) - but indeed I believe having the switch output forwarded to nixos-rebuild rather than only written to the logs seems sensible. #503032 and #506745 are both WIP refactors that go in that direction.
