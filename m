From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfp: remove `cudatoolkit`, modernize
Date: Tue, 11 Aug 2026 22:41:06 +0000
Message-ID: <551647.c5259693657@nixpkgs.nixlore.dev>
In-Reply-To: <551647@nixpkgs.nixlore.dev>
References: <551647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551647#issuecomment-5259693657
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar commit for this used for testing something else that I hadn't presented as a PR yet, so a couple of notes

* If you're enabling `__structuredAttrs` you should be able to change `cmakeFlagsArray` -> `cmakeFlags` and `checkFlagsArray` -> `checkFlags`?
* Also, if you're modernizing you could also convert the CMake flags to use the `lib.cmake*` functions.
