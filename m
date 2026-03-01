From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Sun, 01 Mar 2026 23:18:47 +0000
Message-ID: <493446.c3981274615@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3981274615
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolute tl;dr: I think what really matters is ensuring that the power state of the modem is correctly set to low before suspend (maybe also the `off` power state works).
