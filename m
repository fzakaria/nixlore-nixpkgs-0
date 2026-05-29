From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: cleanup, fix on aarch64-linux and darwin
Date: Fri, 29 May 2026 07:36:28 +0000
Message-ID: <524173.c4572118828@nixpkgs.nixlore.dev>
In-Reply-To: <524173@nixpkgs.nixlore.dev>
References: <524173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4572118828
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, let's only apply the SANITIZE_PR patch on aarch64 because upstream they seem a bit dubious about it.

You mean, removing this one?
```
    # Fix determinism check in rotation_averaging_test
    # https://github.com/colmap/colmap/pull/4426
    (fetchpatch {
      url = "https://github.com/colmap/colmap/commit/ddaf779f9a4c81072abec5ac769c9bc8ab43a84e.patch";
      hash = "sha256-dbs+TNfa4o5L79+krPpF4VmP8PhFHtzYZehYZbsnx5s=";
    })
```
