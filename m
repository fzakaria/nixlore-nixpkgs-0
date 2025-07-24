From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.openssh: use notify-reload for sshd
Date: Thu, 24 Jul 2025 22:21:54 +0000
Message-ID: <427620.c3115176745@nixpkgs.nixlore.dev>
In-Reply-To: <427620@nixpkgs.nixlore.dev>
References: <427620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427620#issuecomment-3115176745
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably also add this to `sshd@.service`, otherwise looks good to me :)

Ubuntu has `sshd.service` as `Type=notify` but `sshd@.service` as `Type=simple`. I'd need to test that first, since it might be Ubuntu being weird but maybe they know something I don't.
