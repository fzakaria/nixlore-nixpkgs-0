From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kata-runtime: make the package updateable by nixpkgs-update
Date: Mon, 21 Sep 2026 21:09:20 +0000
Message-ID: <565277.c5767553168@nixpkgs.nixlore.dev>
In-Reply-To: <565277@nixpkgs.nixlore.dev>
References: <565277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565277#issuecomment-5767553168
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm It specifies `passthru.updateScript` to build an update script that also updates the images all in one go.
