From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn-4: init at 4.0.0.beta15
Date: Mon, 01 Jun 2026 02:28:25 +0000
Message-ID: <525633.r4398090132@nixpkgs.nixlore.dev>
In-Reply-To: <525633@nixpkgs.nixlore.dev>
References: <525633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525633#pullrequestreview-4398090132
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this is correct. `sourceRoot` should be `flash_attn/cute`.

If you want I can split out flash-attn-4 from https://github.com/NixOS/nixpkgs/pull/525141.

Reference: <https://github.com/Dao-AILab/flash-attention/blob/fa4-v4.0.0.beta15/.github/workflows/publish-fa4.yml#L67-L71>
