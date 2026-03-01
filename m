From: "NicoWeio" <NicoWeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thunderbird: add languagePacks config
Date: Sun, 01 Mar 2026 17:20:20 +0000
Message-ID: <473129.c3980554414@nixpkgs.nixlore.dev>
In-Reply-To: <473129@nixpkgs.nixlore.dev>
References: <473129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473129#issuecomment-3980554414
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bartoostveen Thanks, I didn't know about htmlq! 
I think I have built a working update script now, but the [Thunderbird update.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/mailreaders/thunderbird/update.nix) calls the [Firefox one](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/update.nix). Assuming we want to keep it that way, is it really fine to touch Firefox in this PR?
