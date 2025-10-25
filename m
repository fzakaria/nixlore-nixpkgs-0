From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencolorio_1: fix build with cmake4, yaml-cpp_0_3: init at 0.3.0
Date: Sat, 25 Oct 2025 01:43:20 +0000
Message-ID: <455325.c3445447105@nixpkgs.nixlore.dev>
In-Reply-To: <455325@nixpkgs.nixlore.dev>
References: <455325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455325#issuecomment-3445447105
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I just noticed that `opencolorio_1` is broken.

However, since `djv` is the only package depending on `opencolorio_1`, and it already [supports `opencolorio v2.4.2` in `v3.2.0`][1], would it make sense to bump `djv` and drop `opencolorio_1`?

cc @blitz as the maintainer of `djv`

[1]: https://github.com/darbyjohnston/DJV/blob/22efbdbbb43b2746b7c91b0d8d8354d1f55d14ea/ChangeLog.md?plain=1#L6
