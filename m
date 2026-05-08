From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Fri, 08 May 2026 16:54:53 +0000
Message-ID: <513476.c4408213947@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-4408213947
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the error nixpkgs-review gave me, "Sandbox mode is only available on Linux platforms" but I still wanted to post the results of the nixpkgs-review as a form of regression check against this PR.

Annoyingly, this PR in particular is about darwin sandbox, so we got exactly the combination that nixpkgs-review errors on. Maybe you can try https://github.com/Mic92/nixpkgs-review/issues/55#issuecomment-3048248276
