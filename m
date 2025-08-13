From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uv: 0.8.6 -> 0.8.11
Date: Wed, 13 Aug 2025 22:39:12 +0000
Message-ID: <432133.r3117912271@nixpkgs.nixlore.dev>
In-Reply-To: <432133@nixpkgs.nixlore.dev>
References: <432133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432133#pullrequestreview-3117912271
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!
There is always a tradeoff between

(A) force tool X to use dependency Y from `nixpkgs`, hardcoding its path. This is more "pure" but gives less flexibility to the user.
(B) add `nixpkgs`'s Y only as a fallback, which lets tool X load Y _impurely_ from the system. This gives greater flexibility to the user, but can lead to unpredictable behaviors.

Do you think of any reason a user would like to provide a specific version/variant of the `uv` binary?

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
