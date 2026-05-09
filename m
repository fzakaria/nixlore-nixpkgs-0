From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Sat, 09 May 2026 23:23:03 +0000
Message-ID: <515997.c4413938245@nixpkgs.nixlore.dev>
In-Reply-To: <515997@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#issuecomment-4413938245
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking I wanted to try an llvm build on Linux, but I remember now that the patched cmake code is already behind some Darwin flags, so yeah adding a Darwin if sounds like the right to do, I can do it when I get back to my computer Tuesday.Upstream didn’t leave any comment, so maybe I’ll try to reach out directly to the dev my CR was assigned to.-- Louis OpterOn May 7, 2026, at 4:53 PM, Michael Hoang ***@***.***> wrote:﻿
@Enzime commented on this pull request.



In pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix:
> +    # Remove once merged with upstream
+    ./clang-base-path-from-cmake-compiler.patch

Should this patch only be applied on macOS so it doesn't cause a ton of Linux rebuilds?

—Reply to this email directly, view it on GitHub, or unsubscribe.You are receiving this because you authored the thread.Message ID: ***@***.***>
