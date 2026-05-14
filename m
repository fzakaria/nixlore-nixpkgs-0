From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.labgrid: fix test_help under python 3.14
Date: Thu, 14 May 2026 13:21:46 +0000
Message-ID: <518712.r4290242001@nixpkgs.nixlore.dev>
In-Reply-To: <518712@nixpkgs.nixlore.dev>
References: <518712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518712#pullrequestreview-4290242001
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{13,14}Packages.labgrid` build on `x86_64-linux`
- Verified that `<exe> --help` passes for all executables in `$out/bin` on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
