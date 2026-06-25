From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lobster: 2026.1 -> 2026.4
Date: Thu, 25 Jun 2026 16:24:19 +0000
Message-ID: <535277.r4572913130@nixpkgs.nixlore.dev>
In-Reply-To: <535277@nixpkgs.nixlore.dev>
References: <535277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535277#pullrequestreview-4572913130
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built it. It works. Not necessarily in this PR, but it would be good to add a checkphase like they do in upstream CI:
https://github.com/aardappel/lobster/blob/c4a33e19555f453cafc52b664930cc94f46a9b01/.github/workflows/build.yml#L40-L41

I also tried to see if I could get it to work with Ninja, as that is what is used upstream as well. But even though it's used upstream, it fails here [because of this line](https://github.com/aardappel/lobster/blob/c4a33e19555f453cafc52b664930cc94f46a9b01/dev/CMakeLists.txt#L180), Ninja complains about it. 

But it builds and works, so I think this update is good.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
