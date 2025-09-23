From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laszip_2: build with autoreconfHook
Date: Tue, 23 Sep 2025 21:58:44 +0000
Message-ID: <445081.c3325678576@nixpkgs.nixlore.dev>
In-Reply-To: <445081@nixpkgs.nixlore.dev>
References: <445081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445081#issuecomment-3325678576
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fine to just force cmake minimum version 3.10. Chances are they don't use anything that changed between 2.6 (or whatever current min version is) and 3.10
