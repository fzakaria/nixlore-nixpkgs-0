From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Wed, 08 Jul 2026 21:09:52 +0000
Message-ID: <537215.c4919240789@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-4919240789
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 1796a27 seems to not help with SSO.  I try to login with google, go through a successful login in Chrome, then I get an XDG dialog that I don't know what to do with:

https://github.com/user-attachments/assets/66e07ee9-17a9-4c9a-b074-cc4ca9499b22

I am running this app with...
```
NIXPKGS_ALLOW_UNFREE=1 nix run --extra-experimental-features flakes --extra-experimental-features nix-command --impure github:minegameYTB/nixpkgs/add/claude-desktop#claude-desktop
```
EDIT:
Okay, I got past the login now.  I had to install it first (`NIXPKGS_ALLOW_UNFREE=1 nix profile install --extra-experimental-features flakes --extra-experimental-features nix-command --impure github:minegameYTB/nixpkgs/add/claude-desktop#claude-desktop
`)
