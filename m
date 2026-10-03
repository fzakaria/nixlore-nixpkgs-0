From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Sat, 03 Oct 2026 16:07:58 +0000
Message-ID: <551532.c5970904421@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-5970904421
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@staticdev, did you read above what the issue was. I don't see the point in updating to a higher version if the features don't work.

For me the VPN has always worked fine with the CLI and GUI, I never had issues on 4.16.5.

The main issue is that we cannot build the rust part of the backend of the app before [this](https://github.com/NixOS/nixpkgs/pull/399775) gets merged because they use `sparse` and nixpkgs does not support that yet. The new protocols don't show at all if we don't have that.
