From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gagit: init at 4
Date: Tue, 22 Sep 2026 18:47:03 +0000
Message-ID: <565810.c5782061047@nixpkgs.nixlore.dev>
In-Reply-To: <565810@nixpkgs.nixlore.dev>
References: <565810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565810#issuecomment-5782061047
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux failure in my nixpkgs-review was due to network issues:

```
> trying https://gitweb.gentoo.org/proj/gagit.git/snapshot/gagit-4.tar.gz
> curl: (22) The requested URL returned error: 502
> Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.
...
> error: cannot download source from any mirror
error: Cannot build '/nix/store/saklbc7l0l2g30h1xc7cr7ygs5vdj9hg-source.drv'.
```
