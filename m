From: "karlskewes" <karlskewes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] COSMIC Stable 1.10.0
Date: Mon, 12 Oct 2026 23:40:39 +0000
Message-ID: <572347.c6134725158@nixpkgs.nixlore.dev>
In-Reply-To: <572347@nixpkgs.nixlore.dev>
References: <572347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572347#issuecomment-6134725158
X-GitHub-Login: karlskewes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not exactly sure what's the issue with cosmic-comp, maybe someone else could help take a look

@salva09 - please see: https://github.com/NixOS/nixpkgs/pull/572347/changes#r4241277156
I had to add the `dontUseJustBuild` to the cosmic-comp flake here: https://github.com/NixOS/nixpkgs/pull/572347/changes#r4241277156
