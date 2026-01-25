From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redmine: symlink /run/redmine dirs in preStart
Date: Sun, 25 Jan 2026 16:03:17 +0000
Message-ID: <483102.c3796871524@nixpkgs.nixlore.dev>
In-Reply-To: <483102@nixpkgs.nixlore.dev>
References: <483102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483102#issuecomment-3796871524
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed that aarch64 fails to start; is that a regression? If not, please mark it as broken.

The test is probably broken on aarch64, but there's not reason to believe that Redmine is broken on aarch64.
