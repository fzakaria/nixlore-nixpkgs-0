From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build ceph with Python 3.12; move to pkgs/by-name
Date: Fri, 19 Sep 2025 03:33:43 +0000
Message-ID: <443671.c3310402928@nixpkgs.nixlore.dev>
In-Reply-To: <443671@nixpkgs.nixlore.dev>
References: <443671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443671#issuecomment-3310402928
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ccicnce113424 I have a feeling that this won't be accepted as is because of the inclusion of the `ceph-s3select-arrow-20-compat.patch`. I've been using that since your https://github.com/NixOS/nixpkgs/pull/426609 and while I understand the caution, I'd love your opinion since carrying a bunch of out of tree packages has it's own maintenance overhead (with the obvious caveat that I've done the same thing with rocksdb 7.9 here).
