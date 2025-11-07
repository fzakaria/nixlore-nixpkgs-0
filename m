From: "thegu5" <thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.thumbnail: add thegu5 to maintainers
Date: Fri, 07 Nov 2025 13:56:18 +0000
Message-ID: <459105.c3502707725@nixpkgs.nixlore.dev>
In-Reply-To: <459105@nixpkgs.nixlore.dev>
References: <459105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459105#issuecomment-3502707725
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at this package closer, something doesn't seem to be working right (mpv log output when opening a video):
```
[file] Cannot open file '/nix/store/gma5w2jynssddv7qlg29kkcxan3474ar-mpv-thumbnail-script-0.5.4/share/mpv/scripts/mpv_thumbnail_script_{client_osc,server}.lua': No such file or directory
Failed to open /nix/store/gma5w2jynssddv7qlg29kkcxan3474ar-mpv-thumbnail-script-0.5.4/share/mpv/scripts/mpv_thumbnail_script_{client_osc,server}.lua.
```
Maybe something changed with how passthru.scriptName is handled?
