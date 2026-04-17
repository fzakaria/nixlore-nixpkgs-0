From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/workflows: build nixos manual on PRs targeting staging-nixos
Date: Fri, 17 Apr 2026 09:27:46 +0000
Message-ID: <509875.r4127588738@nixpkgs.nixlore.dev>
In-Reply-To: <509875@nixpkgs.nixlore.dev>
References: <509875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509875#pullrequestreview-4127588738
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit: non-package commit scopes are supposed to reflect the directory structure.

Admittedly, we do use `ci`, `github`, and `.github` somewhat interchangeably. But never capitalised.

I think the correct scope would be `github/workflows/build:` or `github/workflows:`? `ci:` (uncapitalized) is also fine.
