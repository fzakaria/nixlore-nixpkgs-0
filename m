From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.uradvd: init
Date: Tue, 16 Sep 2025 16:21:01 +0000
Message-ID: <443391.r3230768587@nixpkgs.nixlore.dev>
In-Reply-To: <443391@nixpkgs.nixlore.dev>
References: <443391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443391#pullrequestreview-3230768587
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO the NixOS tests are primarily geared towards testing our NixOS modules. It does make little sense to just test the binary without any functional tests, i.e. if the generated RA is correct.
