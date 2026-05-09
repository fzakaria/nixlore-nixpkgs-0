From: "xela-zone" <xela-zone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: firmware updater can not update steam controller (2026)
Date: Sat, 09 May 2026 05:34:53 +0000
Message-ID: <518150.c4411605521@nixpkgs.nixlore.dev>
In-Reply-To: <518150@nixpkgs.nixlore.dev>
References: <518150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518150#issuecomment-4411605521
X-GitHub-Login: xela-zone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my entirely uneducated best guess: stable (25.11) is still using the steam udev rules from 3+ months ago, getting those added would likely allow the steam client the permissiosn to talk directly to the puck.
