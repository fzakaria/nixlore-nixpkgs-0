From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons: fix update scripts
Date: Mon, 13 Oct 2025 07:29:34 +0000
Message-ID: <450498.c3396210992@nixpkgs.nixlore.dev>
In-Reply-To: <450498@nixpkgs.nixlore.dev>
References: <450498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450498#issuecomment-3396210992
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > pass2fail also needs extraArgs = [ "--version=branch" ];, else it will attempt to update to the tag.
> 
> When I tested this, it didn't change the hash, so a r-ryantm PR shouldn't get made.

Not sure about that, because this has [happened before](https://github.com/NixOS/nixpkgs/pull/438308) where only the version changed.
