From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meld: 3.23.1 -> 3.24.0
Date: Sun, 05 Jul 2026 13:22:11 +0000
Message-ID: <533583.r4631379610@nixpkgs.nixlore.dev>
In-Reply-To: <533583@nixpkgs.nixlore.dev>
References: <533583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533583#pullrequestreview-4631379610
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Crashes immediately with
```
CRITICAL Gtk: _gtk_style_provider_private_get_settings: assertion 'GTK_IS_STYLE_PROVIDER_PRIVATE (provider)' failed
```
even for
```
meld --version
```
when run on a GUI-less system (but this is an upstream issue).
