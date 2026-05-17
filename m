From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove IFD
Date: Sun, 17 May 2026 09:03:17 +0000
Message-ID: <521022.r4305154112@nixpkgs.nixlore.dev>
In-Reply-To: <521022@nixpkgs.nixlore.dev>
References: <521022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521022#pullrequestreview-4305154112
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

After some more sleep and a more careful look trying to spot differences in behavior, i found a broken `if`.

Please fix the broken `if` (either by repairing the jq expression, or just removing it as it is imo unnecessary).

An escape hatch from the upstream config as done in `dnscrypt-proxy` would also be appreciated.
