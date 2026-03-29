From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sun, 29 Mar 2026 09:04:26 +0000
Message-ID: <431820.c4149746336@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-4149746336
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@Notarin Is there any 32 bit programs that exist in nixpkgs?~~ Dumb question, there are a couple doing some research.

I think the idea is to make `stdenv_32bit` point to `Program Files(x86)` then regular stdenv to `Program Files`
However the programs inside of the `Program Files` folders, what is the traditional directory structure. Like if I build for some packages & just install packages, what does the tree show in the folder. An program could be msvc.

- Nix store: keep it as the same /share, /bin, /lib, etc. 
- Program Files: Get symlinked directly to the nix store.
