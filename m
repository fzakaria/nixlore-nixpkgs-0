From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Sat, 10 Oct 2026 13:44:30 +0000
Message-ID: <571418.r5479145772@nixpkgs.nixlore.dev>
In-Reply-To: <571418@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#pullrequestreview-5479145772
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This derivation need dbus in its runtime.
Otherwise I get this error, when I try and open the filepicker (File>Open...).

```
2026-10-10T13:43:13.944Z ERROR [?] rfd::backend::xdg_desktop_portal::portal::libdbus: Can't connect to a portal: libdbus-1.so not found
2026-10-10T13:43:13.944Z WARN  [?] rfd::backend::xdg_desktop_portal: Using zenity fallback
2026-10-10T13:43:13.944Z ERROR [?] rfd::backend::xdg_desktop_portal: Failed to pick files with zenity: No such file or directory (os error 2)
```

I am not sure about adding zenity.

I have tested saving and opening a document and it works after this.
ps.
I use Cosmic
