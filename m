From: "Zhaith-Izaliel" <Zhaith-Izaliel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Sun, 25 May 2025 00:57:26 +0000
Message-ID: <306159.c2907534670@nixpkgs.nixlore.dev>
In-Reply-To: <306159@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#issuecomment-2907534670
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this PR still being worked on ? ~~I tried reproducing the derivation on my config and it doesn't build swhkd anymore due to somehow missing `libudev` during build (when it's supposed to be in `systemd` however).~~

EDIT: I made a mistake and wrote `buildInput` instead of `buildInputs`. It works x) Sorry for the inconvenience.
