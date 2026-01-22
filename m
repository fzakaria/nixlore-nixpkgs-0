From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_dockerTools:_preserve_xattrs_from_buildImage_ro?= =?utf-8?q?ot-layer_and_layeredIm=E2=80=A6?=
Date: Thu, 22 Jan 2026 23:01:08 +0000
Message-ID: <463986.c3787177576@nixpkgs.nixlore.dev>
In-Reply-To: <463986@nixpkgs.nixlore.dev>
References: <463986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463986#issuecomment-3787177576
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Thanks for catching that and thanks for your reference script, I don't know why I completely forgot about that part. Just added 94a5dbdbfe7a, implementing your suggestion. What do you think? I (currently) don't know of a way of triggering and testing the "no xattrs support"-scenario, though.
