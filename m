From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-08-10
Date: Thu, 14 Aug 2025 06:08:01 +0000
Message-ID: <432489.c3187083325@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489#issuecomment-3187083325
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval failure wasn't from the merge conflict.

Both 01c4d563f1535 and caf7e71f074b9 added `pythonRelaxDeps = [ "httpx-sse" ];` to the same package, prefering the older commit and deleting the most recent one.

cc @mweinelt / @fabaff
