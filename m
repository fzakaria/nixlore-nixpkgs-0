From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jportaudio: init at 0-unstable-2025-10-24
Date: Fri, 24 Oct 2025 07:27:55 +0000
Message-ID: <439674.rc2459148487@nixpkgs.nixlore.dev>
In-Reply-To: <439674@nixpkgs.nixlore.dev>
References: <439674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439674#discussion_r2459148487
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portaudio-java/package.nix b/pkgs/by-name/po/portaudio-java/package.nix

This package should be called `jportaudio` in my opinion. There are more references to `jportaudio` than `portaudio-java`:
```
╭─david@xiatian ~/Downloads/portaudio-java (cmake)
╰─ rg -li portaudio-java | wc -l
1
╭─david@xiatian ~/Downloads/portaudio-java (cmake)
╰─ rg -li jportaudio | wc -l    
12
```
