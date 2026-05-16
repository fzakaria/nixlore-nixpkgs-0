From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logseq: slow to start
Date: Sat, 16 May 2026 11:02:18 +0000
Message-ID: <520647.c4466649708@nixpkgs.nixlore.dev>
In-Reply-To: <520647@nixpkgs.nixlore.dev>
References: <520647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520647#issuecomment-4466649708
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this not the same issue as https://github.com/NixOS/nixpkgs/issues/506354?
I fixed it in https://github.com/NixOS/nixpkgs/pull/515504
I did not backport it to stable because I didn't realize that stable also increased the default electron version.

I will try to backport it.
