From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: 3.0.2 -> 3.1.2
Date: Mon, 11 Aug 2025 04:17:04 +0000
Message-ID: <428994.c3173225337@nixpkgs.nixlore.dev>
In-Reply-To: <428994@nixpkgs.nixlore.dev>
References: <428994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428994#issuecomment-3173225337
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can drop `cpuinfo` from `buildInputs`: https://gitlab.com/AOMediaCodec/SVT-AV1/-/commit/60c308f1ace21a6d5e4fdd285a86d9d17e56c8cf
