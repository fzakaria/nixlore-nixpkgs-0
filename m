From: "7karni" <7karni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindustry: 152.2 -> 153, fix `buildPhase`
Date: Wed, 03 Dec 2025 19:14:45 +0000
Message-ID: <467556.c3608428986@nixpkgs.nixlore.dev>
In-Reply-To: <467556@nixpkgs.nixlore.dev>
References: <467556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467556#issuecomment-3608428986
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Scope for improvement:** More thorough patching possible. Several upstream `build.gradle` files can be patched with `sed` to remove irrelevant platforms entirely e.g. [`add(Android){...}`](https://github.com/Anuken/Arc/blob/52269919b2644144eef5e4bb948b465d36f58d19/arc-core/build.gradle#L78C1-L110C2).
