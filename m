From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev: 0-unstable-2026-01-11 -> 0-unstable-2026-01-14
Date: Wed, 14 Jan 2026 23:35:36 +0000
Message-ID: <480029.c3752188619@nixpkgs.nixlore.dev>
In-Reply-To: <480029@nixpkgs.nixlore.dev>
References: <480029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480029#issuecomment-3752188619
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage I'm not sure what is causing the issues on `x86_64-darwin`. Should I mark `x86_64-darwin` as broken?

No idea... Yes, you may add:
```nix
meta = {
  ...
  badPlatforms = [
    # error: Invalid DNS result order
    "x86_64-darwin"
  ];
};
