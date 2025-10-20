From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test failure: opensshTest
Date: Mon, 20 Oct 2025 21:17:03 +0000
Message-ID: <453782.c3423752887@nixpkgs.nixlore.dev>
In-Reply-To: <453782@nixpkgs.nixlore.dev>
References: <453782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453782#issuecomment-3423752887
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the records I tried to revert https://github.com/openssh/openssh-portable/commit/a729163c56ecc002c0cb04db56e7d86ceec2e8b0 because that seemed a good candidate but also got a failure when building/running the test.

> I still wonder how it's possible that the tests break for us. Surely the upstream would run them before releasing?

I have the same question. The most probable thing I see is that we do not have the same `nativeCheckInputs`
