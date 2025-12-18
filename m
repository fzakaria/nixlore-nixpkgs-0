From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] faust2: 2.81.10 -> 2.83.1, unpin LLVM
Date: Thu, 18 Dec 2025 09:07:53 +0000
Message-ID: <471911.c3669230301@nixpkgs.nixlore.dev>
In-Reply-To: <471911@nixpkgs.nixlore.dev>
References: <471911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471911#issuecomment-3669230301
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`liquidwar` is the only holdout now, because it depends on `guile_2_0`, which is broken. Fortunately, `liquidwar` is the only dependent of it, so I'm just going to ignore both and someone that cares for dead videogames can fix it later.
