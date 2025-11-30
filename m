From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Sun, 30 Nov 2025 20:44:07 +0000
Message-ID: <465963.c3593340621@nixpkgs.nixlore.dev>
In-Reply-To: <465963@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#issuecomment-3593340621
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from the coments I would suggest to add a integration test for this so any issues would be caught at review time. Something simple like a page that triggers a command that wouldn't be available at first but is because of the passthru it is available in the unit environment.
