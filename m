From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/modules: add suggestions to invalid option name errors
Date: Wed, 24 Sep 2025 16:51:21 +0000
Message-ID: <442263.r3263796270@nixpkgs.nixlore.dev>
In-Reply-To: <442263@nixpkgs.nixlore.dev>
References: <442263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442263#pullrequestreview-3263796270
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt i think the only unresolved thing is changing the suggestions to  `(filter (levenshteinAtMost 2 arg)) ` as @roberth already requested to avoid possible slowdowns on large names.

This would also make it consistent with `callPackageWith`
