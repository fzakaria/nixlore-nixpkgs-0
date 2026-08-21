From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeSetupHook: use explicit substitution and enable structuredAttrs
Date: Fri, 21 Aug 2026 09:58:41 +0000
Message-ID: <552708.c5368383614@nixpkgs.nixlore.dev>
In-Reply-To: <552708@nixpkgs.nixlore.dev>
References: <552708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552708#issuecomment-5368383614
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, on the one hand I'd like it if we could just assume that any substitution values we get passed are always strings, but we could also use `filterAttrs` on the `makeSetupHook` side to filter out nulls so we don't generate a `--subst-var` for those?
