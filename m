From: "Mohabdo21" <Mohabdo21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Wed, 21 Jan 2026 16:39:10 +0000
Message-ID: <475202.c3779514151@nixpkgs.nixlore.dev>
In-Reply-To: <475202@nixpkgs.nixlore.dev>
References: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202#issuecomment-3779514151
X-GitHub-Login: Mohabdo21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here. The issue occurred during automatic switching between A2DP and HFP (headset and handsfree). I simply disabled auto-switching, and it works for me:
`wpctl settings --save bluetooth.autoswitch-to-headset-profile false`
