From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vhs: recording failed (ttyd: navigation failed)
Date: Thu, 18 Jun 2026 07:22:53 +0000
Message-ID: <532638.c4739126269@nixpkgs.nixlore.dev>
In-Reply-To: <532638@nixpkgs.nixlore.dev>
References: <532638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532638#issuecomment-4739126269
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not looked to me likke this is related to `libuv` which i have just start maintaining (nothing changes in `libuv` in that window of time). Quick skim this issue, i feels like this is related to libwebsocket bump `2e8f6f5eab0e`, but im not entirely sure.
