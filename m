From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped: 2.2.12 -> 2.4.0
Date: Wed, 04 Nov 2026 10:59:31 +0000
Message-ID: <583124.c6628949508@nixpkgs.nixlore.dev>
In-Reply-To: <583124@nixpkgs.nixlore.dev>
References: <583124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583124#issuecomment-6628949508
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought PR https://github.com/NixOS/nixpkgs/pull/522956 would fix the error, but no, the build still fails with this error:
```
Error: system module needs: nimGCunref
```
And it happens specifically in the tests.
