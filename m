From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use toLower on CPE product field
Date: Tue, 06 Oct 2026 00:16:12 +0000
Message-ID: <567232.r5422277975@nixpkgs.nixlore.dev>
In-Reply-To: <567232@nixpkgs.nixlore.dev>
References: <567232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567232#pullrequestreview-5422277975
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Excellent idea.
I can confirm the lower case observation based on my experience - I'm currently playing around with some tooling to automatically assign CPEs to some packages in nixpkgs. A quick check of my cursed database [1] which contains lots of relatively important/popular packages with missing CPEs reveals that not a single one of them has an uppercase product name.

[1] A collection of JSON files of suggested CPE assignments by Repology, the pagination of the API is broken though so there's no way to deterministically get a complete list. The assignments are generally solid, by now I've checked a significant number by hand with good results.

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
