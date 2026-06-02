From: "chpohl" <chpohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redisearch: int at 8.8.0
Date: Tue, 02 Jun 2026 09:06:27 +0000
Message-ID: <526088.rc3339990855@nixpkgs.nixlore.dev>
In-Reply-To: <526088.patch.fa67719a95c4@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev> <526088.patch.fa67719a95c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088#discussion_r3339990855
X-GitHub-Login: chpohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalablevectorsearch/tomlplusplus.patch b/pkgs/by-name/sc/scalablevectorsearch/tomlplusplus.patch

This patch is identical to `deps/VectorSimilarity/deps/ScalableVectorSearch/cmake/patches/tomlplusplus_v330.patch` in the RediSearch source. If using the FETCHCONTENT_SOURCE_DIR approach, this file can be removed entirely since the patch can be referenced from the fetched source:
```
patches = [
  "${redisearchSrc}/deps/VectorSimilarity/deps/ScalableVectorSearch/cmake/patches/tomlplusplus_v330.patch"
];
```
