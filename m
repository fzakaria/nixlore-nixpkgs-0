From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synology-drive-client: 3.5.1-16101 -> 4.0.1-17885
Date: Sat, 10 Jan 2026 14:38:40 +0000
Message-ID: <474063.r3646910051@nixpkgs.nixlore.dev>
In-Reply-To: <474063@nixpkgs.nixlore.dev>
References: <474063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474063#pullrequestreview-3646910051
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the darwin hash.
Not sure what the best way to do that is.

I used:
nix-prefetch-url \
  https://global.synologydownload.com/download/Utility/SynologyDriveClient/4.0.1-17885/Mac/Installer/synology-drive-client-17885.dmg
  
  and then
  nix hash to-sri sha256:1ranqgwhwf1avkyix97px4fv229dy21mvg2zk8mgw2niiz1vpcnj
  
  If there is a better way, please let me know.
