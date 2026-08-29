From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: avoid replacing "awk" in store paths
Date: Sat, 29 Aug 2026 22:47:02 +0000
Message-ID: <557806.c5465325103@nixpkgs.nixlore.dev>
In-Reply-To: <557806@nixpkgs.nixlore.dev>
References: <557806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557806#issuecomment-5465325103
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how that would work. The relevant files invoke awk from `PATH`, not via full path to the binary.
