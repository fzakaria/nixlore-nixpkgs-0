From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tor: Issue with unix-socket targeting onion services.
Date: Tue, 20 Jan 2026 15:55:12 +0000
Message-ID: <481673.c3773634497@nixpkgs.nixlore.dev>
In-Reply-To: <481673@nixpkgs.nixlore.dev>
References: <481673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481673#issuecomment-3773634497
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, even though `JoinsNamespaceOf=` is meant to share sockets and other IPC mechanisms, I currently cannot see any way to automatically use it because the socket needs to be created in `/tmp` to begin with.
