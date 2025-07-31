From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: crashes when attempting to start screenshare
Date: Thu, 31 Jul 2025 03:46:55 +0000
Message-ID: <429341.c3138462266@nixpkgs.nixlore.dev>
In-Reply-To: <429341@nixpkgs.nixlore.dev>
References: <429341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429341#issuecomment-3138462266
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No PulseAudio daemon running, or not running as session daemon.

Does it work if you disable all audio in your zoom settings?   Maybe it's failing to capture system audio and crashing out

I'm investigating an broken video acceleration issue with my `AMD Radeon 780M` and zen browser, I don't think it's related to your issue but if you suspect its video driver related you could try using nixGL to test that (nixGL at least temporarily solves video acceleration for zen for me)

```sh
nix profile install github:nix-community/nixGL --impure
nixGL zoom
```
