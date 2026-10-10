From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcraft: init at 0.14.0
Date: Sat, 10 Oct 2026 13:32:49 +0000
Message-ID: <571437.r5479115091@nixpkgs.nixlore.dev>
In-Reply-To: <571437@nixpkgs.nixlore.dev>
References: <571437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571437#pullrequestreview-5479115091
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This derivation need dbus in its runtime. 
Otherwise I get this error, when I try and open a pdf.
```
2026-10-10T13:30:55.163Z ERROR [?] rfd::backend::xdg_desktop_portal::portal::libdbus: Can't connect to a portal: libdbus-1.so not found
2026-10-10T13:30:55.163Z WARN  [?] rfd::backend::xdg_desktop_portal: Using zenity fallback
2026-10-10T13:30:55.164Z ERROR [?] rfd::backend::xdg_desktop_portal: Failed to pick file with zenity: No such file or directory (os error 2)
```
I am not sure about adding zenity.

I have tested opening a pdf and it works after this.
ps.
I use Cosmic
