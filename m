From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libldac-dec: wireplumber crashes when receiving ldac audio over bluetooth
Date: Fri, 24 Apr 2026 17:37:01 +0000
Message-ID: <511056.c4315134193@nixpkgs.nixlore.dev>
In-Reply-To: <511056@nixpkgs.nixlore.dev>
References: <511056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511056#issuecomment-4315134193
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ldacBtDecodeSupport is disabled by default https://github.com/NixOS/nixpkgs/blob/9fbfe38ef3db396b357c3438c016d0dbc8cb7129/pkgs/by-name/pi/pipewire/package.nix#L76 you can try enable it. Or you already enabled it?
