From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-backend: 0.2.4 -> 0.3.0
Date: Wed, 18 Nov 2026 21:30:52 +0000
Message-ID: <589874.r5965490481@nixpkgs.nixlore.dev>
In-Reply-To: <589874@nixpkgs.nixlore.dev>
References: <589874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589874#pullrequestreview-5965490481
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New ldflags: `-ldflags "-X github.com/nimbolus/terraform-backend/pkg/version.Version=${VERSION}"`
