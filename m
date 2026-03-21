From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libreoffice-fresh: 25.8.2.2 -> 26.2.1.2, libreoffice-still: 25.2.6.2 -> 25.8.5.2, libreoffice-collabora: 25.04.1-1 -> 25.04.9-4
Date: Sat, 21 Mar 2026 22:55:50 +0000
Message-ID: <502046.rc2970464332@nixpkgs.nixlore.dev>
In-Reply-To: <502046.rc2970463494@nixpkgs.nixlore.dev>
References: <502046@nixpkgs.nixlore.dev> <502046.rc2970463494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502046#discussion_r2970464332
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch
> @@ -116,18 +138,6 @@ index 5f008a55b1c0..c6ae2a9023de 100644
> [...]
> -index 91d51ef40d48..f4447b5f7f35 100644
> ---- i/sw/qa/extras/odfexport/odfexport4.cxx
> -+++ w/sw/qa/extras/odfexport/odfexport4.cxx
> -@@ -1196,6 +1196,7 @@ CPPUNIT_TEST_FIXTURE(Test, testMidnightRedlineDatetime)
> -     // - Error: "2001-01-01" does not satisfy the "dateTime" type
> -     // because "2001-01-01T00:00:00" became "2001-01-01" on roundtrip.
> -     loadAndReload("midnight_redline.fodt");
> -+    return; // fails on aarch64

Oh I see in any case the aarch64-linux problem is not there anymore
