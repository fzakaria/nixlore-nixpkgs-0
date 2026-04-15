From: "alexphanna" <alexphanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtwebengine: dependent apps hang on start with GBM warning on NVIDIA
Date: Wed, 15 Apr 2026 02:18:54 +0000
Message-ID: <508998.c4248663189@nixpkgs.nixlore.dev>
In-Reply-To: <508998@nixpkgs.nixlore.dev>
References: <508998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508998#issuecomment-4248663189
X-GitHub-Login: alexphanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary solution that works for jellyfin-desktop for me is to launch it using the following environment variable:

```
QTWEBENGINE_FORCE_USE_GBM=0 jellyfin-desktop
```
