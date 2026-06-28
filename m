From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmplay2: yt-dlp update
Date: Sun, 28 Jun 2026 22:52:39 +0000
Message-ID: <522179.c4827649404@nixpkgs.nixlore.dev>
In-Reply-To: <522179@nixpkgs.nixlore.dev>
References: <522179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522179#issuecomment-4827649404
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ProxyVT
@kashw2

here is new version of qmplay2

https://github.com/user-attachments/assets/28352efb-33c1-4108-ad61-7d50e54056bd

not sure this message is needed with nix manager, at my flake i also add
```
substituteInPlace src/gui/MainWidget.cpp \
  --replace-fail \
    'if (settings.getBool("AutoUpdates"))' \
    'if (false) // nix: disabled, updates are managed by nixpkgs'
```
https://github.com/user-attachments/assets/2aab610d-2249-40a1-843b-e1cf4d7c629b
