From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: use DynamicUser after 26.05
Date: Mon, 02 Mar 2026 13:46:19 +0000
Message-ID: <494338.c3984508786@nixpkgs.nixlore.dev>
In-Reply-To: <494338@nixpkgs.nixlore.dev>
References: <494338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494338#issuecomment-3984508786
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This over complicates things. Just change the default to DynamicUser for everyone to make debugging things easier.

So you won't mind breaking these setups to the `nixos-unstable` users? It won't be too hard for them to workaround the permissions etc.?
