From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.coloraide: 5.1 -> 6.1
Date: Sat, 06 Dec 2025 21:20:25 +0000
Message-ID: <468520.c3621164922@nixpkgs.nixlore.dev>
In-Reply-To: <468520@nixpkgs.nixlore.dev>
References: <468520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468520#issuecomment-3621164922
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda updated the `repo` attribute as suggested. Thanks for the context.

Since `pname` has no re-use as it did when the source was using `fetchPypi`, should we remove `pname` from the `let...in` block?
