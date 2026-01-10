From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Sat, 10 Jan 2026 01:53:50 +0000
Message-ID: <478539.rc2678162928@nixpkgs.nixlore.dev>
In-Reply-To: <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2678162928
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix

I would love to make this the default someday. Probably not a good user experience to do it now, though: my NixOS+home-manager closure has about 1000 distinct pname+version combinations that are unmaintained.

On the other hand, maybe that visibility (and the threat of implementing [RFC 180](https://github.com/NixOS/rfcs/blob/master/rfcs/0180-broken-package-removal.md)) would help decrease that number...
