From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: ensure kernel-doc.py and split-man.pl are executable for patchShebangs
Date: Mon, 04 Aug 2025 16:37:00 +0000
Message-ID: <430879.c3151470333@nixpkgs.nixlore.dev>
In-Reply-To: <430879@nixpkgs.nixlore.dev>
References: <430879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430879#issuecomment-3151470333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Referring to Sandro’s comment on #430657:
> 
> As an alternative to `lib.escapeShellArgs` one could simply use `toString` (which is equivalent to `lib.concatStringsSep " "` for lists), that assumes however that the strings in the list do not contain any characters requiring shell escaping.
> 
> This is certainly the case for the list as it is specified _now_. I believe however that this is bad practice even if it is very common in nixpkgs. The list will be used as arguments to a shell command and as such they should be escaped, even if we know that the _current_ list definition does not contain characters requiring escaping.

I was more thinking of just running chmod +x on all files in that directory to not miss any.
