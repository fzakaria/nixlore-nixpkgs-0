From: "Feeflak" <Feeflak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: No Microphone Audio Input
Date: Fri, 14 Aug 2026 12:28:09 +0000
Message-ID: <531001.c5293282117@nixpkgs.nixlore.dev>
In-Reply-To: <531001@nixpkgs.nixlore.dev>
References: <531001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531001#issuecomment-5293282117
X-GitHub-Login: Feeflak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the only fix i've found for this is by using davinci box and uninstalling pipewire alsa and installing alsa-pulseaudio in distrobox: sudo dnf remove pipewire-alsa sudo dnf install alsa-plugins-pulseaudio
> 
> distrobox then uses pulseaudio into pipewire-pulse on the nix host
> 
> i did dick around with trying to get resolve to use alsa pulseaudio natively in nix, but i was unsuccessful sadly

that's better than nothing. I'll try it out myself
