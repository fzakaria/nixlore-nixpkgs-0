From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ocrmypdf: 16.11.1 -> 16.12.0
Date: Thu, 13 Nov 2025 01:20:43 +0000
Message-ID: <460811.c3524671033@nixpkgs.nixlore.dev>
In-Reply-To: <460811@nixpkgs.nixlore.dev>
References: <460811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460811#issuecomment-3524671033
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it succeeds it likely works as upstream likes to pin very eagerly.

So what's the point of keeping any of upstream's pins? I'd argue you should set `pythonRelaxDeps = true` in that case.
