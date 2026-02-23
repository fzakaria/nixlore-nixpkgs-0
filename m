From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec: 0.2.0 -> 0.2.3
Date: Mon, 23 Feb 2026 17:32:16 +0000
Message-ID: <492182.c3946220808@nixpkgs.nixlore.dev>
In-Reply-To: <492182@nixpkgs.nixlore.dev>
References: <492182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492182#issuecomment-3946220808
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package will need to have its `meta.changelog` be updated to `"https://github.com/chojs23/ec/releases/tag/v${finalAttrs.version}"` as part of the PR. I am the maintainer but I am unsure how I propose a change to the auto-generated PR by the bot 😅.

Do I close this PR and make by own, or can I somehow amend this? E.g. by pushing to `https://github.com/r-ryantm/nixpkgs/tree/auto-update/ec?ref=auto-update/ec`
