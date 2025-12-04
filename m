From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Thu, 04 Dec 2025 20:11:49 +0000
Message-ID: <465963.c3614149052@nixpkgs.nixlore.dev>
In-Reply-To: <465963@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#issuecomment-3614149052
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might also want to package https://github.com/45Drives/tools and add it to `cockpitPath`. It's an optional dependency but from what I understand will provide more complete output by using their `lsdev` script instead of `lsblk` from `util-linux`. It can be done in a followup PR after this one is merged since cockpit-zfs works without it.
