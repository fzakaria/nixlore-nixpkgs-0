From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-backup: unstable-2021-10-27 -> 0-unstable-2026-06-05; lepton: remove
Date: Wed, 01 Jul 2026 18:30:45 +0000
Message-ID: <536806.r4611947774@nixpkgs.nixlore.dev>
In-Reply-To: <536806@nixpkgs.nixlore.dev>
References: <536806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536806#pullrequestreview-4611947774
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm that gb-backup no longer needs the lepton dependency, since it just uses a Go package. See https://github.com/leijurv/gb/commit/922d4249a3bf0a34daa268cf745c37e1a41ad0d6

Lepton has a known security vulnerability and is archived, so therefor won't receive fixes. Also hasn't been maintained in nixpkgs much.

Looks good.

Reviewed-by: patka-123 <patka-123@users.noreply.github.com>
