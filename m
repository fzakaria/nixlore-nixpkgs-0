From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_hunspell.th=5FTH:_experimental-2024-04-15_?= =?utf-8?q?=E2=86=92_0-unstable-2025-12-23?=
Date: Thu, 25 Dec 2025 08:26:44 +0000
Message-ID: <473605.rc2646726872@nixpkgs.nixlore.dev>
In-Reply-To: <473605.patch.08c6a1a0671b@nixpkgs.nixlore.dev>
References: <473605@nixpkgs.nixlore.dev> <473605.patch.08c6a1a0671b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473605#discussion_r2646726872
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
> @@ -969,14 +969,14 @@ rec {
>    th_TH = th-th;
>    th-th = mkDict {
>      pname = "hunspell-dict-th-th";
> -    version = "experimental-2024-04-15";
> +    version = "experimental-2025-12-23";

Why is this version `experimental`? According to our versioning policy it should be `0-unstable-2025-12-23`
