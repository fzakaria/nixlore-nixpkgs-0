From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wxpython_4_3: init at 4.3.2, kicad: use wxwidgets_3_3
Date: Wed, 14 Oct 2026 11:40:52 +0000
Message-ID: <573953.c6167497878@nixpkgs.nixlore.dev>
In-Reply-To: <573953@nixpkgs.nixlore.dev>
References: <573953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573953#issuecomment-6167497878
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wxWidgets 3.3.x are development releases. If wxPython 4.3.x requires wxWidgets 3.3.x, I think you should instead create a new Python package named `python3Packages.wxpython_4_3`.
