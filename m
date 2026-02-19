From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: mark package as insecure
Date: Thu, 19 Feb 2026 12:58:14 +0000
Message-ID: <491337.c3927136215@nixpkgs.nixlore.dev>
In-Reply-To: <491337@nixpkgs.nixlore.dev>
References: <491337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491337#issuecomment-3927136215
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will require a bit more work, it will impact too many packages right now if we mark it insecure.

We might need to disable the S3 tests in `pkgs/by-name/ar/arrow-cpp/package.nix` and `pkgs/by-name/ce/ceph/arrow-cpp-19.nix` until arrow-cpp upstream do something about it.  
https://github.com/apache/arrow/issues/47908
