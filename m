From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_*: add additional CVEs to vulnerable versions
Date: Sat, 11 Jul 2026 18:17:55 +0000
Message-ID: <540440.c4948253686@nixpkgs.nixlore.dev>
In-Reply-To: <540440@nixpkgs.nixlore.dev>
References: <540440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540440#issuecomment-4948253686
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small issue:

26.05 doesn't have `pnpm_10_34_0`, but rather only `pnpm_10` which ships 10.34.0. This means that ALL pnpm_10 consumers would become insecure if we backported this.

How should we deal with this? If we update pnpm_10 and introduce pnpm_10_34_0 (like we did in https://github.com/NixOS/nixpkgs/pull/525381), we risk breaking downstream users.
