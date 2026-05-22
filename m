From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mup: fix build with gcc 15
Date: Fri, 22 May 2026 10:43:07 +0000
Message-ID: <522819.r4344756032@nixpkgs.nixlore.dev>
In-Reply-To: <522819@nixpkgs.nixlore.dev>
References: <522819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522819#pullrequestreview-4344756032
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Fedora does the same: https://src.fedoraproject.org/rpms/mup/blob/18ec96e744f347675c015e79750706e90305ade9/f/mup.spec#_49
- Verified that `mup` builds on `x86_64-linux`
- Verified that the `$out/bin/mupmate` binary opens the mupmate GUI on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
