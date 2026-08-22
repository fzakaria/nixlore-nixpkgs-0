From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] R updates
Date: Sat, 22 Aug 2026 23:09:38 +0000
Message-ID: <552051.rc3837233028@nixpkgs.nixlore.dev>
In-Reply-To: <552051.rc3827345541@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev> <552051.rc3827345541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051#discussion_r3837233028
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix

This test passes fine when using a relaxed sandbox, which is probably how the build succeeds on hydra. Should we disable this test on darwin?
