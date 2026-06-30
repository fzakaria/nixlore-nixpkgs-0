From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.locust-cloud: disable set of flaky tests
Date: Tue, 30 Jun 2026 06:51:55 +0000
Message-ID: <535598.c4840677391@nixpkgs.nixlore.dev>
In-Reply-To: <535598@nixpkgs.nixlore.dev>
References: <535598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535598#issuecomment-4840677391
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems ofborg also finds `test_second_level_imports` flaky

It appears so. I am unable to replicate these test failures locally on `x86_64-linux` or `aarch64-linux`.

I have updated this PR to disable all the tests that use the problematic function, namely `from locust_cloud.import_finder import get_imported_files`.
