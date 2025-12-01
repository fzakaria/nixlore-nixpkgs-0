From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modrinth-app-unwrapped: 0.10.5 -> 0.10.23
Date: Mon, 01 Dec 2025 18:40:11 +0000
Message-ID: <466573.c3598281676@nixpkgs.nixlore.dev>
In-Reply-To: <466573@nixpkgs.nixlore.dev>
References: <466573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466573#issuecomment-3598281676
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #463705 did not fix the darwin build tho?

So please rebase to pull all the changes from the pr, wtth updating it and then add `xcbuild` to your buildInputs.
