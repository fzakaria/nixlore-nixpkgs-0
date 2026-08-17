From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chafa: enable strictDeps, enable structuredAttrs, modernize
Date: Mon, 17 Aug 2026 20:15:57 +0000
Message-ID: <553658.rc3798497153@nixpkgs.nixlore.dev>
In-Reply-To: <553658.rc3797802756@nixpkgs.nixlore.dev>
References: <553658@nixpkgs.nixlore.dev> <553658.rc3797802756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553658#discussion_r3798497153
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix

Done. I don't like that position though, imo it makes more sense for `strictDeps` to be placed somewhere near the inputs because it interacts with those, and `__structuredAttrs` somewhere out of the way because it's often not very relevant for simple packages and should not be among the first things you see when you look at the package.
