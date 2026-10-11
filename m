From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sun, 11 Oct 2026 02:05:14 +0000
Message-ID: <547296.c6104457782@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-6104457782
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what else is wrong. Could be that there's something wrong with the prefix. Think the `.NET SDK trustedroots not found` error is the main issue. Might want to try reinstalling the .NET SDK, which it could be .NET 10 from your logs, or recreate the prefix.
