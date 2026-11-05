From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: add normaliseNixPaths override
Date: Thu, 05 Nov 2026 00:38:19 +0000
Message-ID: <575458.r5778080781@nixpkgs.nixlore.dev>
In-Reply-To: <575458@nixpkgs.nixlore.dev>
References: <575458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575458#pullrequestreview-5778080781
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not convinced it's a good idea to deviate from upstream here, especially by adding an optional patch that is disabled by default. This adds an additional maintenance and testing burden, which in practice will mean that this patch will eventually just break.

Users who want this feature can apply the patch themselves or ask upstream. It doesn't make sense for us to dictate that certain paths shouldn't appear on the list, as opposed to non-nix paths.
