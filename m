From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Node.js 22 end-of-life
Date: Tue, 03 Nov 2026 23:54:58 +0000
Message-ID: <581880.c6618553473@nixpkgs.nixlore.dev>
In-Reply-To: <581880@nixpkgs.nixlore.dev>
References: <581880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581880#issuecomment-6618553473
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: There is an issue with the current version of NodeJS in nixpkgs (24.21.0 currently in master) - see https://github.com/nodejs/node/issues/65446 - so I cannot update `thunderhub` which triggers this issue in the `better-sqlite3` dependency:

https://github.com/NixOS/nixpkgs/blob/98204b8c01a2c815ffa85771dc670b7debd88a06/pkgs/by-name/th/thunderhub/package.nix#L28-L30

The fix for this issue landed in 24.22.0 - so we can bump `thunderhub` after nodejs_24 update hits master (currently it is in staging) - see https://nixpk.gs/pr-tracker.html?pr=574050
