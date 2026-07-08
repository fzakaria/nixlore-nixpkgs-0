From: "kevinholtkamp" <kevinholtkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Wed, 08 Jul 2026 18:32:04 +0000
Message-ID: <539560.c4918048966@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-4918048966
X-GitHub-Login: kevinholtkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that version 3.0.1 on Android does work with server 2.7.5.

Regarding the breaking changes, I'd personally say that other than the removal of `pgvecto.rs`, they seem relatively minor.

Maybe the default package could be set based on the vector extension, similar to how the postgresql module does it?


I'm not that knowleged on this topic though, so please tell me if this is a dumb idea lol
