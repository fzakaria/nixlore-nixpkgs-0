From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add compat for IP SANs to minica fallback
Date: Tue, 17 Feb 2026 00:35:52 +0000
Message-ID: <479212.c3911192988@nixpkgs.nixlore.dev>
In-Reply-To: <479212@nixpkgs.nixlore.dev>
References: <479212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479212#issuecomment-3911192988
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MiniCA supports IP SANs when passed over the command line, same as domain names.

It does not seem to support generating certificates from CSRs at all, so this seems to be an existing limitation we have.
