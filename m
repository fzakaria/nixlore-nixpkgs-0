From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installed-tests.gjs: fix build
Date: Fri, 28 Aug 2026 09:17:03 +0000
Message-ID: <557190.r5049694085@nixpkgs.nixlore.dev>
In-Reply-To: <557190@nixpkgs.nixlore.dev>
References: <557190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557190#pullrequestreview-5049694085
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works, I'm not 100% sure this is the right approach though.
If the installed-tests of gjs need the typelibs, shouldn't the gjs package itself somehow make sure it has them for testing? Having to add the typelibs here *could* indicate the package is actually not installed correctly / is actually missing them (or it could just mean the test itself needs them). If it's the latter we should maybe add a link as a proof?

I'm unfortunately not really familiar enough with installed-tests, neither here in NixOS nor in upstream. So maybe I'm just talking nonsense :)
