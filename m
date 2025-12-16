From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: Tray icon missing
Date: Tue, 16 Dec 2025 01:22:15 +0000
Message-ID: <449783.c3658296210@nixpkgs.nixlore.dev>
In-Reply-To: <449783@nixpkgs.nixlore.dev>
References: <449783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449783#issuecomment-3658296210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you test if the following fixes that: 

    ln -s "$out/share/element/electron/build/icon.png" "$out/share/element/icon.png"

If so, please open a PR with it.
