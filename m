From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frigate: check config before starting service
Date: Fri, 01 Aug 2025 00:25:15 +0000
Message-ID: <429985.c3141727276@nixpkgs.nixlore.dev>
In-Reply-To: <429985@nixpkgs.nixlore.dev>
References: <429985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429985#issuecomment-3141727276
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bypassing the overridden package for config tests sounds like asking for trouble. We cannot infer the correct build-time package, so cross won't work.
