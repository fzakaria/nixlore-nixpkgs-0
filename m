From: "porst17" <porst17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: udev rule restarts wpa_supplicant when a Wi-Fi Direct (P2P) group interface is created, breaking all P2P connections (Miracast)
Date: Wed, 09 Dec 2026 17:53:32 +0000
Message-ID: <599681.c7560648125@nixpkgs.nixlore.dev>
In-Reply-To: <599681@nixpkgs.nixlore.dev>
References: <599681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599681#issuecomment-7560648125
X-GitHub-Login: porst17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strong +1 for skipping the rule whenever NetworkManager is enabled, rather than only excluding p2p-*. I am seeing wpa_supplicant error messages during boot when udev renames wlan0 to wlo1. wpa_supplicant gets killed and restarted. I am not using Wifi actively on this host, but seeing errors and failed units during boot is still annoying.
