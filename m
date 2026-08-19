From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamtype: 0.9.1 -> 0.9.2
Date: Wed, 19 Aug 2026 06:08:16 +0000
Message-ID: <553936.rc3810482133@nixpkgs.nixlore.dev>
In-Reply-To: <553936.patch.741c1daf0169@nixpkgs.nixlore.dev>
References: <553936@nixpkgs.nixlore.dev> <553936.patch.741c1daf0169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553936#discussion_r3810482133
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamtype/package.nix b/pkgs/by-name/te/teamtype/package.nix

Is there a reason not to just set the env var `TEAMTYPE_DEBUG_BINARY`  instead of substituting in this file? That's kind of the reason there is an env var being read in the first place.
