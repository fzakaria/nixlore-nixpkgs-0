From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] weblate: 5.17 -> 2026.6.1
Date: Mon, 15 Jun 2026 14:28:37 +0000
Message-ID: <520436.c4708969502@nixpkgs.nixlore.dev>
In-Reply-To: <520436@nixpkgs.nixlore.dev>
References: <520436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520436#issuecomment-4708969502
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks eval on staging where the default python is 3.14. This is because some package in `finalAttrs.passthru.dependencies` is null in python314Packages.

https://github.com/NixOS/nixpkgs/actions/runs/27552652147/job/81443068196
