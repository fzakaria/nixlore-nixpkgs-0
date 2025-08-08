From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pihole-ftl: deletion service creates corrupt sqlite database
Date: Fri, 08 Aug 2025 18:38:15 +0000
Message-ID: <431856.c3168975508@nixpkgs.nixlore.dev>
In-Reply-To: <431856@nixpkgs.nixlore.dev>
References: <431856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431856#issuecomment-3168975508
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @anicolao, sorry about this, it didn't come up in my testing.
Could you check for any logs in `/var/log/pihole` when you get the chance?
Also for any output from pihole-ftl-log-deleter.service perhaps?
I'll try to repro myself
