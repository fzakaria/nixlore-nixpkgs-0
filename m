From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.8.3 -> 0.8.4
Date: Fri, 01 Aug 2025 10:39:56 +0000
Message-ID: <429657.c3144114445@nixpkgs.nixlore.dev>
In-Reply-To: <429657@nixpkgs.nixlore.dev>
References: <429657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429657#issuecomment-3144114445
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures of `python3Packages.uv-build` occur due to `man-db` failing to build, which is a transitive dependency of `maturin`
