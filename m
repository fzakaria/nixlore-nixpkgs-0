From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: use Rust where possible
Date: Tue, 27 Jan 2026 21:02:08 +0000
Message-ID: <484324.c3807519627@nixpkgs.nixlore.dev>
In-Reply-To: <484324@nixpkgs.nixlore.dev>
References: <484324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484324#issuecomment-3807519627
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, the Linux kernel makes a similar check:
> 
> https://github.com/NixOS/nixpkgs/blob/f8159fb110823aec35833f82605eacdd41aacb71/pkgs/os-specific/linux/kernel/generic.nix#L113
> 
> where `lib.meta.availableOn` is:
> 
> https://github.com/NixOS/nixpkgs/blob/f8159fb110823aec35833f82605eacdd41aacb71/lib/meta.nix#L302-L305

I can't remember where I copied my check from, but that's definitely neater. I'll amend now.
