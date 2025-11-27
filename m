From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openboardview: update to 9.95.2 supporting cmake 4, a new update.sh script
Date: Thu, 27 Nov 2025 14:15:10 +0000
Message-ID: <453563.c3586093656@nixpkgs.nixlore.dev>
In-Reply-To: <453563@nixpkgs.nixlore.dev>
References: <453563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453563#issuecomment-3586093656
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenBoardView releases are quite a mess. Versions .90. are alpha, .95. are beta. owever, non-.90 and non-.95 versions can no longer be easily compiled with recent compilers, so we’re essentially forced to accept at least beta releases.

Pre-releases were used in the past, but they haven’t proven particularly useful. Closing this in favor of a simple update #465066 for now. Will consider re-reintroducing the update script in the future in case there is a stronger need for it.
