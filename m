From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Mon, 22 Jun 2026 18:48:11 +0000
Message-ID: <533961.c4771764904@nixpkgs.nixlore.dev>
In-Reply-To: <533961@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#issuecomment-4771764904
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change fixes the compilation for me. I18n is broken, but I suspect this is not related this change:

   Thanks for testing.

   I can reproduce the i18n/resource path issue too. It looks unrelated to this build fix:
 qelectrotech is compiled with upstream's default `/usr/local/share/qelectrotech/...` paths
 while nixpkgs installs the resources under `$out/share/qelectrotech/...`.

   I'd keep this PR scoped to the build fix.
