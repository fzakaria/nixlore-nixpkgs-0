From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Wed, 10 Sep 2025 16:11:12 +0000
Message-ID: <439314.c3275621193@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3275621193
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a non‐functioning hardening flag is pretty confusing, even if it’s harmless in this case.

Does it make sense to keep the hardening flag as a way to turn a package that would build but silently disable PIE into a build failure? That might be a remaining use for it but I don't know if it's a good use. :sweat_smile:
