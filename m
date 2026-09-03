From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored Chromium/Electron versions
Date: Thu, 03 Sep 2026 12:18:36 +0000
Message-ID: <559231.c5525632351@nixpkgs.nixlore.dev>
In-Reply-To: <559231@nixpkgs.nixlore.dev>
References: <559231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559231#issuecomment-5525632351
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can resolve 3 more versions:

- trilium-desktop: share/trilium/resources/app.asar contains an Electron version declaration of 43.4.0, Nixpkgs removes its libraries and launches with 43.4.1
- obs-studio: Release/libcef.so contains Chrome/127.0.6533.120
- isabelle: bundled VSCodium installation contains an Electron declaration of 37.6.0 / Chromium 138.0.7204.251, Nixpkgs replaces it with Electron 43.4.1
