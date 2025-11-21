From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: start with graphical-session.target
Date: Fri, 21 Nov 2025 18:55:30 +0000
Message-ID: <463783.c3564243438@nixpkgs.nixlore.dev>
In-Reply-To: <463783@nixpkgs.nixlore.dev>
References: <463783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463783#issuecomment-3564243438
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the associated PR fixes startup in plasma wayland, plasma x11, and sway.

The sway-specific issue in the videos [here](https://github.com/NixOS/nixpkgs/issues/463578#issuecomment-3563525561) appears to be unrelated to this PR and manifests with our without this PR.
