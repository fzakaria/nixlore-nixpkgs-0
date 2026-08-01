From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Sat, 01 Aug 2026 07:58:15 +0000
Message-ID: <478061.c5150515857@nixpkgs.nixlore.dev>
In-Reply-To: <478061@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#issuecomment-5150515857
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test description says: "Notes: This test should be run in SERIAL only. " When I run `nixpkgs-review`(on x86_64-linux) it passed for serial and only failed for parallel. We should filter it out for the parallel version.
