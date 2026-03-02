From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: 0.18.3 -> 0.18.4
Date: Mon, 02 Mar 2026 21:49:35 +0000
Message-ID: <495826.c3987108913@nixpkgs.nixlore.dev>
In-Reply-To: <495826@nixpkgs.nixlore.dev>
References: <495826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495826#issuecomment-3987108913
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Me neither, but since it’s about a CVE
> 
> The CVE has absolutely nothing to do with go version.

I know, but `buildGoModule` still points to `1.25`. It takes some time for it to point to `1.26` which is needed here. Since its a CVE, it is kinda okay to use an explicit version here and revert to the old way when everything is up to date.
But as usual, the PR will probably not get merged quickly. If the update happens, we can just revert back to using `buildGoModule` and thats it :)
