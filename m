From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shaperglot: 0.6.4 -> 1.2.1
Date: Tue, 21 Jul 2026 07:03:01 +0000
Message-ID: <543992.r4742085806@nixpkgs.nixlore.dev>
In-Reply-To: <543992@nixpkgs.nixlore.dev>
References: <543992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543992#pullrequestreview-4742085806
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like v1.0.0 was a "rewrite in Rust" and had some API incompatibilities: https://github.com/googlefonts/shaperglot/releases/tag/v1.0.0

It's not the cause of the notobuilder failure though (it seems broken on master already due to an unrelated problem in `opentype-feature-freezer`).

Reviewed-by: danc86 <danc86@users.noreply.github.com>
