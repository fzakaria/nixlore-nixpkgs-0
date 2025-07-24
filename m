From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsoup_2_4: mark vulnerable
Date: Thu, 24 Jul 2025 07:49:13 +0000
Message-ID: <427813.c3112427260@nixpkgs.nixlore.dev>
In-Reply-To: <427813@nixpkgs.nixlore.dev>
References: <427813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427813#issuecomment-3112427260
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems our `caja-extensions` is already at 1.28.0, which includes that patch. I guess this change was missed in the update (https://github.com/NixOS/nixpkgs/commit/39efd9dbbc960ce8102f5aa0cd3b9966696d4528).

Good catch about both of those two, personally i am not sure how to best go through that list and make sure nothing actually important breaks beyond looking at the packages, checking for updates/patches, and migrating them away. Feel free to push to my branch or make an additional PR, both is fine to me.
