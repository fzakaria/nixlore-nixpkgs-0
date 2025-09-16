From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Hard-code log directory to /var/log/murmur
Date: Tue, 16 Sep 2025 22:00:19 +0000
Message-ID: <442806.c3300482431@nixpkgs.nixlore.dev>
In-Reply-To: <442806@nixpkgs.nixlore.dev>
References: <442806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442806#issuecomment-3300482431
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> likely a worse option...

It is worse, because the NixOS module still doesn't create the directory and set proper permissions.
