From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Wed, 20 May 2026 09:49:55 +0000
Message-ID: <505103.c4496980345@nixpkgs.nixlore.dev>
In-Reply-To: <505103@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#issuecomment-4496980345
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid this within nixpkgs I was thinking about converting `pnpm` to a proper alias, so that CI will fail for any package that doesn't pin pnpm.

But extending the error reported by the config hook is also a good improvement.
