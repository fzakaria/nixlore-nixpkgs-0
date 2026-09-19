From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Sat, 19 Sep 2026 19:01:26 +0000
Message-ID: <528328.c5744545613@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#issuecomment-5744545613
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to RimSort 1.14.0.

The commit titles have been updated. Good catch.

As requested https://github.com/NixOS/nixpkgs/pull/528328#discussion_r4000776505, I also modified the `pname` of the package `python3Packages.stemworkspy` to `steamworks`. So now there are 2 unrelated packages: `steamworks` and `python3Packages.steamworks` (the upstream repository is https://github.com/philippj/SteamworksPy, but its `setup.py` uses only `steamworks`). PyPI uses `steamworkspy`: https://pypi.org/project/steamworkspy/, but the package has not been updated there for a long time. If this is not the desired result, let me know. 

Thanks for the reviews.
