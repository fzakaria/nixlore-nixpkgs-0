From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: After/Want network-online.target
Date: Thu, 26 Nov 2026 17:31:07 +0000
Message-ID: <544745.c7199153906@nixpkgs.nixlore.dev>
In-Reply-To: <544745@nixpkgs.nixlore.dev>
References: <544745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544745#issuecomment-7199153906
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd unit that nlnet labs ships just specifies `After=network.target`. This makes sense, since it caches RPKI data and can serve it early that way. I don't think this change is appropriate.
