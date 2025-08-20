From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numpy_1: unpin Cython
Date: Wed, 20 Aug 2025 11:37:48 +0000
Message-ID: <435176.r3136180584@nixpkgs.nixlore.dev>
In-Reply-To: <435176@nixpkgs.nixlore.dev>
References: <435176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435176#pullrequestreview-3136180584
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Unpinning python doesn't break newer python versions and enables building numpy for python 3.11 which is necessary for blender to work. Thank you.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
