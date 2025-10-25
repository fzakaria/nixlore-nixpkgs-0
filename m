From: "adeci" <adeci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprsysteminfo: upstream fix qt6 dep
Date: Sat, 25 Oct 2025 05:14:53 +0000
Message-ID: <455451.c3445875189@nixpkgs.nixlore.dev>
In-Reply-To: <455451@nixpkgs.nixlore.dev>
References: <455451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455451#issuecomment-3445875189
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the correct policy for such cases is not changing from a tag to a rev (which would make it an unstable package) but instead fetching the fix with `fetchpatch` and putting it in `packages` until the fix makes it to a stable release.

Thank you for letting me know! I made changes, sorry about that
