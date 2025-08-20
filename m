From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Wed, 20 Aug 2025 20:33:45 +0000
Message-ID: <435249.rc2289235512@nixpkgs.nixlore.dev>
In-Reply-To: <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2289235512
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -14,29 +15,46 @@
>    embedSamurai ? false,
>    buildDocs ? true,

~~personally I'd still like to get rid of this option and thus also enable it for muonStandalone by default.~~

After spending more time on the package I'm in favor of keeping it as discussed in later reviews.
