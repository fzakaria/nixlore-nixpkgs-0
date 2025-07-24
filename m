From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccinifier-gui: 9.0.0 -> 9.1.0; build from source
Date: Thu, 24 Jul 2025 02:34:42 +0000
Message-ID: <427816.c3111753940@nixpkgs.nixlore.dev>
In-Reply-To: <427816@nixpkgs.nixlore.dev>
References: <427816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427816#issuecomment-3111753940
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested, looks good.

The desktop file looks like this:

```
[Desktop Entry]
Categories=
Comment=A Tauri App
Exec=catppuccinifier-gui
StartupWMClass=catppuccinifier-gui
Icon=catppuccinifier-gui
Name=catppuccinifier-gui
Terminal=false
Type=Application
```

We might edit Categories and Comment with `desktop-file-edit`.
