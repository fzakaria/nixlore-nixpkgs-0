From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-unittest: fix plugin.yaml for 1.1.0 platformCommand
Date: Mon, 22 Jun 2026 09:25:03 +0000
Message-ID: <527250.r4542452294@nixpkgs.nixlore.dev>
In-Reply-To: <527250@nixpkgs.nixlore.dev>
References: <527250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527250#pullrequestreview-4542452294
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the patch! I left a few comments inline for consideration.

In addition to inline comments to consider, please also fix the title to refer to the correct attribute name for the derivation - which is `kubernetes-helmPlugins.helm-unittest`.

---

Side note: this breakage inspired me to [propose](https://github.com/NixOS/nixpkgs/pull/534190) a smoke test that should help us avoid a similar situation in the future.
