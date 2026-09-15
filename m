From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: XDG mime type is not set up automatically
Date: Tue, 15 Sep 2026 22:20:08 +0000
Message-ID: <563726.c5688872360@nixpkgs.nixlore.dev>
In-Reply-To: <563726@nixpkgs.nixlore.dev>
References: <563726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563726#issuecomment-5688872360
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those settings (`xdg.mimeApps.defaultApplicationPackages` and `programs.zathura.package`) are not in NixOS. It looks like this might be a home-manager issue.

Note that zathura's desktop files are split by plugin, so if you directly mention the desktop file by name, you should set it to the one for whatever PDF plugin you have installed (default is mupdf, so `"org.pwmt.zathura-pdf-mupdf.desktop"` in that case).

> This did not happen before

before what?
