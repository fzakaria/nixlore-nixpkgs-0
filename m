From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightcraft: init at 0.13.0
Date: Sat, 10 Oct 2026 16:32:58 +0000
Message-ID: <571423.r5479844345@nixpkgs.nixlore.dev>
In-Reply-To: <571423@nixpkgs.nixlore.dev>
References: <571423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571423#pullrequestreview-5479844345
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation need dbus in its runtime.
Otherwise I nothing happens when I try and open the filepicker (File>Import Photos...).

```
lightcraft: ERROR rfd::backend::xdg_desktop_portal::portal::libdbus: Can't connect to a portal: libdbus-1.so not found
lightcraft: WARN rfd::backend::xdg_desktop_portal: Using zenity fallback
lightcraft: ERROR rfd::backend::xdg_desktop_portal: Failed to pick folder with zenity: No such file or directory (os error 2)
lightcraft: ERROR rfd::backend::xdg_desktop_portal::portal::libdbus: Can't connect to a portal: libdbus-1.so not found
lightcraft: WARN rfd::backend::xdg_desktop_portal: Using zenity fallback
lightcraft: ERROR rfd::backend::xdg_desktop_portal: Failed to pick files with zenity: No such file or directory (os error 2)
```

I have tested saving and opening a project and it works after this.
ps.
I use Cosmic
