From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kftray: init at 0.27.30
Date: Thu, 16 Jul 2026 00:41:04 +0000
Message-ID: <450805.c4986769008@nixpkgs.nixlore.dev>
In-Reply-To: <450805@nixpkgs.nixlore.dev>
References: <450805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450805#issuecomment-4986769008
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now:

- Bumped kftray to latest version (0.27.30)
- Fixed various nix warnings related to pnpm  (fetchPnpmDeps instead of e.g. pnpm_10.fetchDeps)
- Fixed CI which complained about the use of `strictDeps` and `__structuredAttrs`
