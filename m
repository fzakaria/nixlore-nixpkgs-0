From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qbittorrent: fix legacy default mode on declarative installs
Date: Tue, 12 May 2026 23:36:43 +0000
Message-ID: <518616.c4435690343@nixpkgs.nixlore.dev>
In-Reply-To: <518616@nixpkgs.nixlore.dev>
References: <518616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616#issuecomment-4435690343
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries! Your reasoning makes sense to me. I rolled back to the original implementation.

Added myself as a maintainer too. I want to keep an eye on upstream's `changedDefaults[]` going forward, and this bug got me familiar enough with the module to help with future fixes.
