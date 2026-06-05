From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.24 -> 0.0.25
Date: Fri, 05 Jun 2026 19:29:59 +0000
Message-ID: <528484.c4634811769@nixpkgs.nixlore.dev>
In-Reply-To: <528484@nixpkgs.nixlore.dev>
References: <528484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528484#issuecomment-4634811769
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iamanaws I didn't use your exact solution, but I managed to simplify the workaround a lot, thanks to your suggestion. The idea is the same: always use `pnpmWorkspaces` as a space-separated string in both the config and build phases.

Now, when `pnpmConfigHook` supports `__structuredAttrs = true;`, you just need to remove the `preConfigure` hook. Everything else stays the same, and it will work properly.
