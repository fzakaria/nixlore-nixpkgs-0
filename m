From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorcraft: init at 0.17.0
Date: Sat, 10 Oct 2026 14:51:14 +0000
Message-ID: <571429.r5479419718@nixpkgs.nixlore.dev>
In-Reply-To: <571429@nixpkgs.nixlore.dev>
References: <571429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571429#pullrequestreview-5479419718
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This derivation need dbus in its runtime.
Otherwise I get this error, when I try and open the filepicker (File>Open...).

```
2026-10-10T14:50:40.399Z ERROR [main] rfd::backend::xdg_desktop_portal::portal::libdbus: Can't connect to a portal: libdbus-1.so not found
2026-10-10T14:50:40.399Z WARN  [main] rfd::backend::xdg_desktop_portal: Using zenity fallback
2026-10-10T14:50:40.401Z ERROR [main] rfd::backend::xdg_desktop_portal: Failed to pick file with zenity: No such file or directory (os error 2)
```

I am not sure about adding zenity.

I have tested saving and opening a document and it works after this.
ps.
I use Cosmic
