From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ncclient: fix hash
Date: Sun, 14 Sep 2025 04:03:37 +0000
Message-ID: <442775.r3221716853@nixpkgs.nixlore.dev>
In-Reply-To: <442775@nixpkgs.nixlore.dev>
References: <442775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442775#pullrequestreview-3221716853
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is because of https://github.com/ncclient/ncclient/blob/master/.gitattributes and https://github.com/ncclient/ncclient/blob/v0.7.0/ncclient/_version.py#L29-L31. See https://github.com/NixOS/nixpkgs/pull/400551 for how to fix that permanently.
