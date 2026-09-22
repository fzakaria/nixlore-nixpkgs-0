From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minizinc: can't load highs
Date: Tue, 22 Sep 2026 11:49:18 +0000
Message-ID: <565821.c5775916687@nixpkgs.nixlore.dev>
In-Reply-To: <565821@nixpkgs.nixlore.dev>
References: <565821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565821#issuecomment-5775916687
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work when specifying the path to the library on the command line? e.g.:

~~~
minizinc --solver "HiGHS" --highs-dll /nix/store/vil1nmhdfbhbngqd9yjm76lpx3s11z25-highs-1.14.0/lib/libhighs.so /tmp/min.mzn
~~~
