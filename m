From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Wed, 01 Oct 2025 11:46:52 +0000
Message-ID: <447265.c3355949427@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3355949427
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Yes, that is one aspect. Another one is to provide the seemingly preferred native variant to nixpkgs users. This derivation is also easier to override in someone's own nix config to always use the latest available version.

@xiaoxiangmoe The changes look good to me, I just updated my PR based on it. The only question I have is why the darwin build is failing for you? I have an x86_64-darwin machine and the install check is working as expected.
