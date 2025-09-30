From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: remove optional builtins prefixes from prelude functions
Date: Tue, 30 Sep 2025 07:40:17 +0000
Message-ID: <447402.rc2390177537@nixpkgs.nixlore.dev>
In-Reply-To: <447402.patch.6177c4ad724f@nixpkgs.nixlore.dev>
References: <447402@nixpkgs.nixlore.dev> <447402.patch.6177c4ad724f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447402#discussion_r2390177537
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -399,7 +399,7 @@ rec {
>      => true
>      lib.getLicenseFromSpdxIdOr "MY LICENSE" null
>      => null
> -    lib.getLicenseFromSpdxIdOr "MY LICENSE" (builtins.throw "No SPDX ID matches MY LICENSE")

I think this is ok cause we using throw without prefix all the time
