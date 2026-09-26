From: "yodaldevoid" <yodaldevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ccextractor
Date: Sat, 26 Sep 2026 01:35:11 +0000
Message-ID: <557024.c5842005985@nixpkgs.nixlore.dev>
In-Reply-To: <557024@nixpkgs.nixlore.dev>
References: <557024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557024#issuecomment-5842005985
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commit in `gpac` that most likely broke things is [gpac/gpac@138e0b8](https://github.com/gpac/gpac/commit/138e0b804aaf0bf319917067a6ef5473b8713393).
> 
> I don't see anything about this build issue in the `ccextractor` repo.

A correction, this problem was reported (https://github.com/gpac/gpac/issues/3880) and fixed upstream (https://github.com/gpac/gpac/commit/239c20cdfe9dad19580e87f98ca0fd8b55fe560b). A release has not been made with this patch yet. An alternate fix for this issue would be to cherry-pick that patch for `gpac`.
