From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-download-manager: 0.2.1 -> 0.2.2
Date: Sun, 19 Oct 2025 05:45:06 +0000
Message-ID: <453236.c3419236352@nixpkgs.nixlore.dev>
In-Reply-To: <453236@nixpkgs.nixlore.dev>
References: <453236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453236#issuecomment-3419236352
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ### `aarch64-linux`
> > […]
> > 
> >   ❌ 1 package failed to build:
> > 
> > * lomiri.lomiri-docviewer-app
> 
> ```
> 2025-10-18T17:36:09.4101244Z libreoffice> /build/libreoffice-25.2.6.2/unoxml/qa/unit/rdftest.cxx:998:(anonymous namespace)::testDocumentMetadataAccess::TestBody
> 2025-10-18T17:36:09.4101771Z libreoffice> equality assertion failed
> 2025-10-18T17:36:09.4102144Z libreoffice> - Expected: http://docs.oasis-open.org/ns/office/1.2/meta/odf#StylesFile
> 2025-10-18T17:36:09.4102761Z libreoffice> - Actual  : http://docs.oasis-open.org/ns/office/1.2/meta/pkg#Document
> 2025-10-18T17:36:09.4103099Z libreoffice> - different Object
> [...]
> 2025-10-18T17:36:09.4193073Z libreoffice> make[1]: *** [/build/libreoffice-25.2.6.2/solenv/gbuild/CppunitTest.mk:130: /build/libreoffice-25.2.6.2/workdir/CppunitTest/unoxml_rdftest.test] Error 1
> [...]
> 2025-10-18T17:40:03.4723377Z error: Cannot build '/nix/store/cy76i9m92s59jgyw0i6d6bwjyknzmi8q-libreoffice-25.2.6.2.drv'.
> 2025-10-18T17:40:03.4723846Z        Reason: builder failed with exit code 2.
> 2025-10-18T17:40:03.4724082Z        Output paths:
> 2025-10-18T17:40:03.4724360Z          /nix/store/wpr3npcvklj8ki25wg62wgnsckgfdmhk-libreoffice-25.2.6.2
> [...]
> 2025-10-18T17:40:03.4731378Z error: Cannot build '/nix/store/7nmvg8n67bsycr1jsm311kyvggkfl4w0-lomiri-docviewer-app-3.1.3.drv'.
> 2025-10-18T17:40:03.4731807Z        Reason: 1 dependency failed.
> 2025-10-18T17:40:03.4732006Z        Output paths:
> 2025-10-18T17:40:03.4732305Z          /nix/store/5vhayrz9y35z3wpdr1fjaf02a1i0cn3l-lomiri-docviewer-app-3.1.3
> ```
> 
> Issue with `libreoffice`, not with this PR.

Yes, it's another package, not the package you updated. So I think your PR has no problem.
