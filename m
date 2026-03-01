From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: merkuro-calendar: Couldn't load pipewire
Date: Sun, 01 Mar 2026 01:01:25 +0000
Message-ID: <493810.c3978761932@nixpkgs.nixlore.dev>
In-Reply-To: <493810@nixpkgs.nixlore.dev>
References: <493810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493810#issuecomment-3978761932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a standard error message often logged:

```
 ➜ journalctl -e | rg "Couldn't load pipewire-0.3 library"
Mär 01 01:12:09 magnesium gwenview[276680]: Couldn't load pipewire-0.3 library
Mär 01 01:12:10 magnesium dolphin[276693]: Couldn't load pipewire-0.3 library
```
