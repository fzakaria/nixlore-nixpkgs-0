From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: UI scaling issue
Date: Fri, 06 Feb 2026 14:55:38 +0000
Message-ID: <487639.c3860909135@nixpkgs.nixlore.dev>
In-Reply-To: <487639@nixpkgs.nixlore.dev>
References: <487639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487639#issuecomment-3860909135
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce on `nixos-unstable` with [my fork of niri](https://github.com/Naxdy/niri), text looks scaled correctly to me:

https://github.com/user-attachments/assets/65d6f30a-59fc-4b3a-aa67-e24ca232c854

This may be an environment / Qt thing that's going on. Other than niri, I have the entire KDE desktop suite installed (`services.desktopManager.plasma6.enable = true;`), and I'm running my session with:
```nix
environment.sessionVariables = {
  KDE_FULL_SESSION = "true";
  KDE_SESSION_VERSION = "6";
};
```
Without these env vars set, I used to have font scaling issues in Ardour. Perhaps this could be related?
