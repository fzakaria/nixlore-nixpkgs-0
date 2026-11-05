From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: TimedLogin AccessDenied
Date: Thu, 05 Nov 2026 02:55:31 +0000
Message-ID: <562638.c6648414590@nixpkgs.nixlore.dev>
In-Reply-To: <562638@nixpkgs.nixlore.dev>
References: <562638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562638#issuecomment-6648414590
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preceeding the error you posted, is

```
Nov 05 02:50:01 tv gnome-keyring-daemon[13068]: couldn't access control socket: /run/user/60578/keyring/control: No such file or directory
Nov 05 02:50:01 tv gnome-keyring-daemon[13068]: couldn't access control socket: /run/user/60578/keyring/control: No such file or directory
```

60578 is the same user id found in https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/display-managers/gdm.nix#L56
