From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethersync: 0.8.0 -> teamtype: 0.9.0; update editor plugins
Date: Fri, 31 Oct 2025 09:33:21 +0000
Message-ID: <456770.c3472124085@nixpkgs.nixlore.dev>
In-Reply-To: <456770@nixpkgs.nixlore.dev>
References: <456770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456770#issuecomment-3472124085
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to master twice. CI seems to work now.
Thank you for your hints! I did forget to add a message to `pkgs/top-level/aliases.nix`. Done now.

Man pages work. And there are shell completions, just not sure how to properly test them. Seems we don't support elvish and powershell yet, so skipping those for now.

I also added `meta.mainProgram` as I received a `versionCheckHook` warning about it missing.
