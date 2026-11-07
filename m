From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zc-buildout: 5.1.1 -> 5.2.0
Date: Sat, 07 Nov 2026 20:52:25 +0000
Message-ID: <447833.c6712870759@nixpkgs.nixlore.dev>
In-Reply-To: <447833@nixpkgs.nixlore.dev>
References: <447833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447833#issuecomment-6712870759
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update resolves the build failure (could also be resolved through changing the setuptools version we use, but why go through the hassle if the update works as well)
edit: nope, it only worked in this branch pre-merge because it has an old setuptools version...
