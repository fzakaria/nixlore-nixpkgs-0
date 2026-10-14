From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Wed, 14 Oct 2026 22:02:35 +0000
Message-ID: <569006.r5525305203@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#pullrequestreview-5525305203
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd change the wording on `knownVulnerabilities` to
```
"Firefox ESR 140 reached end-of-life on 2026-10-13 and receives no further security fixes"
```
to correct the date to the EOL date. Also, the error will show the package name already, and the `${pname}-${version}` construction drops `unwrapped`, so it's going to appear wrong anyway.

Otherwise, LGTM
