From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 16:21:38 +0000
Message-ID: <434501.r3126392760@nixpkgs.nixlore.dev>
In-Reply-To: <434501@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#pullrequestreview-3126392760
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I like the general direction, this gives us 24924 new packages to build for hydra. I don't think we can do it like this.
