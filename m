From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.telethon: drop patches
Date: Thu, 05 Mar 2026 17:16:22 +0000
Message-ID: <495032.c4006491593@nixpkgs.nixlore.dev>
In-Reply-To: <495032@nixpkgs.nixlore.dev>
References: <495032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495032#issuecomment-4006491593
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also

> also, why are we doing lib.versionOlder instead of just removing those patches?

My first guess would be to support overriding to older versions, but I cannot seem to find any such case in nixpkgs. Perhaps it exists out-of-tree?
