From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim_lk: mark darwin as a badPlatform
Date: Mon, 04 May 2026 13:27:29 +0000
Message-ID: <513306.c4371431229@nixpkgs.nixlore.dev>
In-Reply-To: <513306@nixpkgs.nixlore.dev>
References: <513306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513306#issuecomment-4371431229
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is marked due to some unfixable darwin filesystem access issues

I don't really understand the evidence for this besides [this assertion](https://github.com/NixOS/nixpkgs/issues/308593#issuecomment-3956786085) but either way fine to mark it bad if it's consistently occurring on darwin.
