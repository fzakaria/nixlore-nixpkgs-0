From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjwt: 1.18.1 -> 3.3.2
Date: Wed, 01 Apr 2026 19:53:50 +0000
Message-ID: <505488.r4046705249@nixpkgs.nixlore.dev>
In-Reply-To: <505488@nixpkgs.nixlore.dev>
References: <505488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505488#pullrequestreview-4046705249
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda thanks for the heads-up. Unfortunately, Slurm is incompatible with libjwt-3. I suggest adding `libjwt_1` as a separate version. Btw, there is a newer version:
https://github.com/benmcollins/libjwt/releases/tag/v1.18.4

See also:
[JWT authentication requires libjwt (>= v1.10.0 and < v2)](https://slurm.schedmd.com/jwt.html)
