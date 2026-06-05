From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libsForQt5.qt5: remove attribute
Date: Fri, 05 Jun 2026 06:09:21 +0000
Message-ID: <528188.c4628734899@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188#issuecomment-4628734899
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this causes no rebuilds, is a review from each affected package maintainer required? The package output is identical.

You are right, I don't expect to get a review from all of you. Exactly because the attributes themselves don't change I think it is the honest thing to notify you manually (since the CI bot doesn't do it). I wanted to inform you that the expressions change a little bit in their API.

> Could an alias be added that throws so that downstream users know to use `qt5` directly instead of `libsForQt5.qt5`?

You are correct! I did it.
