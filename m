From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Mon, 22 Jun 2026 05:13:06 +0000
Message-ID: <533961.c4765117788@nixpkgs.nixlore.dev>
In-Reply-To: <533961@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#issuecomment-4765117788
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   Thanks, good catch. You are right: the previous version effectively reintroduced KF5.

   I reworked the fix to keep `BUILD_WITH_KF5=OFF` and added small Qt-only replacements for
 the remaining `KColorButton`/`KColorCombo` uses instead. Locally, `qelectrotech` builds and
 the closure no longer contains KF5/KCoreAddons/KWidgetsAddons.
