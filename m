From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-remote-desktop: Cannot enable remote login as gnome-remote-desktop-configuration service does not have pkenv in PATH
Date: Thu, 25 Jun 2026 20:57:09 +0000
Message-ID: <535360.c4804079319@nixpkgs.nixlore.dev>
In-Reply-To: <535360@nixpkgs.nixlore.dev>
References: <535360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535360#issuecomment-4804079319
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to enable polkit for pkexec to be available.

```
security.polkit.enable = true;
```
