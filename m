From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlrender: build fix due to ffmpeg update
Date: Sun, 16 Nov 2025 11:35:02 +0000
Message-ID: <462183.r3470079189@nixpkgs.nixlore.dev>
In-Reply-To: <462183@nixpkgs.nixlore.dev>
References: <462183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462183#pullrequestreview-3470079189
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Note that it doesn't build on Darwin because feather-tk is broken there: https://github.com/nixos/nixpkgs/commit/3d989ea666f09aa9db1fd513f575982e17efde45, but that's not related to this PR

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
