From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.buildOctavePackage: fix package test behavior for XFAILs
Date: Wed, 18 Mar 2026 00:19:58 +0000
Message-ID: <500186.c4078827326@nixpkgs.nixlore.dev>
In-Reply-To: <500186@nixpkgs.nixlore.dev>
References: <500186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500186#issuecomment-4078827326
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't checked with every package. My thinking is that the whole point of marking a test as XFAIL is that it shouldn't cause the test run to fail.
