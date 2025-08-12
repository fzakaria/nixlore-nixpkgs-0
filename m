From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Make sure network is fully configured before starting
Date: Tue, 12 Aug 2025 12:51:45 +0000
Message-ID: <432867.c3179206946@nixpkgs.nixlore.dev>
In-Reply-To: <432867@nixpkgs.nixlore.dev>
References: <432867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432867#issuecomment-3179206946
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and verified that SSHd starts after the network interfaces were configured.
