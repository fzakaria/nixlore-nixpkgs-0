From: "shimeoki" <shimeoki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/appimage: error while loading shared libraries: libgpg-error.so.0
Date: Sun, 08 Nov 2026 13:40:44 +0000
Message-ID: <580890.c6722213631@nixpkgs.nixlore.dev>
In-Reply-To: <580890@nixpkgs.nixlore.dev>
References: <580890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580890#issuecomment-6722213631
X-GitHub-Login: shimeoki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone searching, the same happened with vial. custom package with `libgpg-error` in `extraPkgs` works. for some reason `libxcb.so` in the qt plugins needs `libgpg-error.so`.
