From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.21 -> 1.2.31
Date: Thu, 17 Sep 2026 19:18:10 +0000
Message-ID: <560021.c5719904188@nixpkgs.nixlore.dev>
In-Reply-To: <560021@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021#issuecomment-5719904188
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is having the end-user provide their own `apicredentials.h` an expected/common usecase? If so, it would be neat to have it an argument at the top like `apiCredentialsH ? null` and then handle it accordingly so people don't have to fiddle with phase overrides themselves.
