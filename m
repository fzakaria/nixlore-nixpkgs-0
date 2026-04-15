From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: apply CVE patches
Date: Wed, 15 Apr 2026 12:27:30 +0000
Message-ID: <510006.c4251969926@nixpkgs.nixlore.dev>
In-Reply-To: <510006@nixpkgs.nixlore.dev>
References: <510006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510006#issuecomment-4251969926
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use `fetchurl` to pull in 4 of the 5 patches, and just use a file for CVE-2026-33947 (with the tests hunk removed)?

`fetchurl` should be a bootstrap primitive so it should be available to `jq` in theory
