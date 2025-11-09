From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencv: update contrib and test data
Date: Sun, 09 Nov 2025 13:27:44 +0000
Message-ID: <459592.c3508318292@nixpkgs.nixlore.dev>
In-Reply-To: <459592@nixpkgs.nixlore.dev>
References: <459592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459592#issuecomment-3508318292
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Leaking name/version into the fod name would do it. 😉

Just found out @kolloch wrote on that topic (back in 2020):
https://blog.eigenvalue.net/nix-rerunning-fixed-output-derivations/
and wrote a `rerunOnChange`: https://github.com/kolloch/nur-packages/blob/master/lib/rerun-fixed.nix
