From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Fri, 24 Jul 2026 09:00:26 +0000
Message-ID: <545150.c5068081759@nixpkgs.nixlore.dev>
In-Reply-To: <545150@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#issuecomment-5068081759
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. Would it be possible to have sops-nix write the file to the config directory of qbittorrent? Quick check of the sops documentation shows that it is possible: https://github.com/Mic92/sops-nix#symlinks-to-other-directories. 

In other words, is your desired behavior already possible with the current qbittorrent module?
