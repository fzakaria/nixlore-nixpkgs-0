From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: fix build by pinning nodejs 22
Date: Thu, 01 Jan 2026 11:44:16 +0000
Message-ID: <475848.c3703608099@nixpkgs.nixlore.dev>
In-Reply-To: <475848@nixpkgs.nixlore.dev>
References: <475848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475848#issuecomment-3703608099
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I seek the root of the problem upstream?

Maybe we should wait for #470517 to be merged, but at the end of the day this is caused by an incomplete upstream package-lock.json, which leads to the mistaken assumption that the downloaded npm dependencies don’t match the package.json.
