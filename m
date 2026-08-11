From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 9.11.0 -> 9.13.0
Date: Tue, 11 Aug 2026 12:51:48 +0000
Message-ID: <549154.r4906397389@nixpkgs.nixlore.dev>
In-Reply-To: <549154@nixpkgs.nixlore.dev>
References: <549154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549154#pullrequestreview-4906397389
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built package and did some interactive testing.

Also built a bunch of nixos tests: `nix build .#nixosTests.calibre-server.{customLibrary,default,hostAndPort,multipleLibraries} .#nixosTests.calibre-web -L
`

[`nixosTests.calibre.basicAuth` is broken on master](https://hydra.nixos.org/job/nixos/unstable/nixos.tests.calibre-server.basicAuth.x86_64-linux), ignoring that one.

Diff looks good 👍

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
