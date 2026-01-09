From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtwebengine
Date: Fri, 09 Jan 2026 23:47:47 +0000
Message-ID: <475938.c3731020413@nixpkgs.nixlore.dev>
In-Reply-To: <475938@nixpkgs.nixlore.dev>
References: <475938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475938#issuecomment-3731020413
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that

- Qt5's qtwebengine is no longer getting updates upstream
- these issues are caused by it being compiled with the now-default GCC 15, and that
- we prolly don't plan on carrying it for too much longer due to known security issues

…pinning its `stdenv` to GCC 14 would prolly be an adequate workaround.
