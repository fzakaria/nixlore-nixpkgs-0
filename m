From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.6 -> 2.4.7
Date: Mon, 23 Mar 2026 13:36:31 +0000
Message-ID: <502563.r3991782028@nixpkgs.nixlore.dev>
In-Reply-To: <502563@nixpkgs.nixlore.dev>
References: <502563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502563#pullrequestreview-3991782028
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The old version encountered such a build failure after `nixpkgs-unstable` update:
```
error: no matching package named `tao-macros` found
```
And this PR solved this problem on my machine.

Reviewed-by: thattemperature <thattemperature@users.noreply.github.com>
