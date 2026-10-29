From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Allow jukebox mode to work
Date: Thu, 29 Oct 2026 01:15:12 +0000
Message-ID: <579919.c6485139360@nixpkgs.nixlore.dev>
In-Reply-To: <579919@nixpkgs.nixlore.dev>
References: <579919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579919#issuecomment-6485139360
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your script uses echo. I suggested `yes` so that it would send the password to the first entry and the confirmation. It worked for me in a test VM but I didn’t try it in the python test script.
