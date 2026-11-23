From: "iimog" <iimog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dcmtk: security issues =< 3.7.1
Date: Mon, 23 Nov 2026 08:53:52 +0000
Message-ID: <591287.c7095973395@nixpkgs.nixlore.dev>
In-Reply-To: <591287@nixpkgs.nixlore.dev>
References: <591287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591287#issuecomment-7095973395
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the first CVE by applying the upstream patch in this PR: https://github.com/NixOS/nixpkgs/pull/592023
The second CVE does not affect this package as it is still on dcmtk 3.7.0 and it affects 3.7.1 only.
So the fix in the PR should be applied and backported, next dcmtk should be updated to 3.7.1 with the additional patch for the second CVE applied.
