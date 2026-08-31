From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Mon, 31 Aug 2026 19:06:57 +0000
Message-ID: <547296.c5483154070@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-5483154070
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, https://github.com/ChrisDKN/Amethyst-Mod-Manager/releases/tag/v2.4.0 has been released.

It's not written in the patchnote, but they now bundle `vgmstream` in their flatpak and appimage builds, which is used in https://github.com/ChrisDKN/Amethyst-Mod-Manager/blob/74d0f18b762d2ac517673f67a03c503694d39655/src/gui_qt/audio_preview.py#L206 (thanks again grep).
