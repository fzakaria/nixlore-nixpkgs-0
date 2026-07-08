From: "packetThrower" <packetThrower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zorite: init at 0.13.0
Date: Wed, 08 Jul 2026 05:32:26 +0000
Message-ID: <539400.c4911679170@nixpkgs.nixlore.dev>
In-Reply-To: <539400@nixpkgs.nixlore.dev>
References: <539400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539400#issuecomment-4911679170
X-GitHub-Login: packetThrower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 0.6.1 (released today — properties bug fixes and a caret sizing fix; [changelog](https://github.com/packetThrower/zorite/blob/v0.6.1/CHANGELOG.md#061---2026-07-07)). Only `version` and `src.hash` changed; `Cargo.lock` is identical to 0.6.0 so `cargoHash` is unchanged. Both build and strict eval (master, `allowAliases = false`) re-verified green on x86_64-linux and aarch64-linux in [the package's staging CI](https://github.com/packetThrower/zorite/actions/runs/28918304071).
