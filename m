From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Pin to GCC 14
Date: Wed, 14 Jan 2026 23:42:01 +0000
Message-ID: <479108.c3752208299@nixpkgs.nixlore.dev>
In-Reply-To: <479108@nixpkgs.nixlore.dev>
References: <479108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479108#issuecomment-3752208299
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `lomiri.morph-browser` – as per `qutebrowser-qt5`, although it seems that upstream has optional Qt 6 support and they are [actively working on improving it](https://gitlab.com/ubports/development/core/morph-browser/-/commits/main?ref_type=HEADS). Depending on the status here, we could either switch it to Qt 6 now, or restore the package once it’s sufficiently matured. AIUI, Lomiri is a fork of Canonical’s abandoned Unity 8/Ubuntu Touch stack, and has had trouble keeping up with Qt 6 in general.

Lomiri is currently being ported to Qt6 upstream. I'm on the team that works on Qt6 porting, but I'm *veeeeeeeeeeeeeery* low on spoons rn, for *toooooooo* many reasons... I think Qt6 Morph already works on Debian though.

I have a draft PR that enables building parts of the DE for Qt6, including Morph Browser, but Morph segfaults while loading its main QML file, and I haven't found the energy to dig into that yet... https://github.com/NixOS/nixpkgs/pull/467662#issuecomment-3651527720
