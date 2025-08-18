From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: autoupdate fix and prevent caching on hydra
Date: Mon, 18 Aug 2025 06:16:06 +0000
Message-ID: <434651.c3195269028@nixpkgs.nixlore.dev>
In-Reply-To: <434651@nixpkgs.nixlore.dev>
References: <434651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434651#issuecomment-3195269028
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it has no problem for the most part. The attempts were just ending in the version not changing. Since androidenv is a large package set configured by a single JSON file, we need to rotate the version when the autoupdate script detects an update, which the hash will accomplish.
