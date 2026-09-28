From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.147.0 -> 1.160.0
Date: Mon, 28 Sep 2026 03:31:35 +0000
Message-ID: <546434.rc4118326722@nixpkgs.nixlore.dev>
In-Reply-To: <546434.rc4115371592@nixpkgs.nixlore.dev>
References: <546434@nixpkgs.nixlore.dev> <546434.rc4115371592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546434#discussion_r4118326722
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circt/sv-lang.nix b/pkgs/by-name/ci/circt/sv-lang.nix

I updated the PR to not override the nixpkgs sv-lang but to create a circt specific derivation. I think this will be easier to maintain.
