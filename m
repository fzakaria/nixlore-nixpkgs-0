From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-next-26.05] [staging-next] perlPackages.HTMLForm: 6.11 -> 6.13
Date: Sun, 04 Oct 2026 14:44:08 +0000
Message-ID: <570162.r5406706114@nixpkgs.nixlore.dev>
In-Reply-To: <570162@nixpkgs.nixlore.dev>
References: <570162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570162#pullrequestreview-5406706114
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

currently failing at e.g. https://hydra.nixos.org/build/347720011

built fine on the three main platforms, as well as the dependent `WWWMechanize` as in the original pr. i can't find any record of this causing breakage on unstable in the period since the original pr, so this should be fine

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
