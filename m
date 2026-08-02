From: "justvam" <justvam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 6.0.2.1 -> 6.0.3
Date: Sun, 02 Aug 2026 00:51:43 +0000
Message-ID: <546550.c5154276897@nixpkgs.nixlore.dev>
In-Reply-To: <546550@nixpkgs.nixlore.dev>
References: <546550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546550#issuecomment-5154276897
X-GitHub-Login: justvam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you buiild and test it? it doesn't build for me, sorry I haven't find time to look into it

It builds and seems to run just fine for me, can draw, etc.

[krita-unwrapped-x86_64-linux.log](https://github.com/user-attachments/files/30624842/krita-unwrapped-x86_64-linux.log)
[krita-plugin-gmic-x86_64-linux.log](https://github.com/user-attachments/files/30624845/krita-plugin-gmic-x86_64-linux.log)
krita-x86_64-linux.log is empty


```
[nix-shell:~/.cache/nixpkgs-review/pr-546550-1]$ krita --version
Fontconfig warning: ignoring en_Latn_US: not a valid region tag
No "haiku" available.
No "macos" available.
No "breeze" available.
Set style "fusion"
krita 6.0.3
```
