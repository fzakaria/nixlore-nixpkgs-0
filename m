From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages are pinned to a vulnerable version of pnpm
Date: Tue, 30 Jun 2026 19:04:42 +0000
Message-ID: <536623.c4847036934@nixpkgs.nixlore.dev>
In-Reply-To: <536623@nixpkgs.nixlore.dev>
References: <536623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536623#issuecomment-4847036934
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zulip is one of those that tries to install insecure pnpm-10.29.2

Zulip should be fixed by the upgrade to 5.12.4: https://github.com/NixOS/nixpkgs/pull/535504 (backported to 26.05 in https://github.com/NixOS/nixpkgs/pull/536160)
