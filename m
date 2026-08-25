From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-08-20
Date: Tue, 25 Aug 2026 13:39:04 +0000
Message-ID: <554614.c5411229412@nixpkgs.nixlore.dev>
In-Reply-To: <554614@nixpkgs.nixlore.dev>
References: <554614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554614#issuecomment-5411229412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Temporarily "fixed" in [921f175](https://github.com/NixOS/nixpkgs/commit/921f175c0ee0b07a873babcd7af9461039e465b4)
> > 
> > 
> > That works for me without issues 🤔
> 
> Thanks to the last line, surely? (first line here in my post)

Yep, I built it with `nix build --eval-system aarch64-darwin -f. python3Packages.httpx2`.
