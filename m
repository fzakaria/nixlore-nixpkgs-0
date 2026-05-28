From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: crash on startup, missing 32-bit libraries & steam now requires user namespaces
Date: Thu, 28 May 2026 11:57:10 +0000
Message-ID: <525154.c4563749303@nixpkgs.nixlore.dev>
In-Reply-To: <525154@nixpkgs.nixlore.dev>
References: <525154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525154#issuecomment-4563749303
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you using some sort of hardened profile?

Nope! Closest relevant-ish things I've got are
```nixos
 security.pam.loginLimits = [{
    domain = "cat";
    type = "hard";
    item = "nofile";
    value = "524288";
  }];
  security.polkit.enable = true;
```
