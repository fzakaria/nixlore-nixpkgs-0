From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/podman: use stable path for catatonit
Date: Mon, 02 Nov 2026 14:30:00 +0000
Message-ID: <579651.c6579700342@nixpkgs.nixlore.dev>
In-Reply-To: <579651@nixpkgs.nixlore.dev>
References: <579651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579651#issuecomment-6579700342
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now moved the default init_path to the podman module instead.
This way a user who doesn't have `virtualization.podman.enable` enabled doesn't end up with an invalid path.
Also added a release note.
