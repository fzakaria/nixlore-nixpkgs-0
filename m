From: "DSeeLP" <DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: finamp: add aarch64 support
Date: Fri, 27 Mar 2026 07:05:52 +0000
Message-ID: <503742.c4140630715@nixpkgs.nixlore.dev>
In-Reply-To: <503742@nixpkgs.nixlore.dev>
References: <503742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503742#issuecomment-4140630715
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know, but I'm not sure how to replicate it in the nix build.
[In CI they patch the shared library used by isar and replace it with one built for aarch64](https://github.com/UnicornsOnLSD/finamp/blob/b8e2f89be30c287e4881a322167afb600135e361/.github/workflows/build.yml#L133-L146)
