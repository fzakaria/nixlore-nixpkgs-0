From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.trivial: add boolToBit
Date: Sat, 20 Sep 2025 20:16:20 +0000
Message-ID: <443913.c3315233443@nixpkgs.nixlore.dev>
In-Reply-To: <443913@nixpkgs.nixlore.dev>
References: <443913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443913#issuecomment-3315233443
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very much against in this current form, because in bash 0 means success while 1 means failure. If we want this, the name of the function has to be unambiguous.

What do you think about renaming it to `boolToBinary`?
