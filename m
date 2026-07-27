From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Mon, 27 Jul 2026 04:41:56 +0000
Message-ID: <545869.rc3654445425@nixpkgs.nixlore.dev>
In-Reply-To: <545869.rc3654429487@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev> <545869.rc3654429487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#discussion_r3654445425
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/patches/remove-failing-installer-tests.patch b/pkgs/by-name/an/anki/patches/remove-failing-installer-tests.patch
> @@ -0,0 +1,13 @@
> [...]
> +index cd1d7a033..da5ee24bc 100644
> +--- a/qt/tests/test_installer.py
> ++++ b/qt/tests/test_installer.py
> +@@ -24,6 +24,8 @@ from tools.build_installer import (
> +     package,
> + )
> + 
> ++pytestmark = pytest.mark.skip()

For some reason it was being ignored. I will try again but it will take a while to rebuild :')
