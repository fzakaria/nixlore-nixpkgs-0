From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: rework env handling in process.run_wrapper
Date: Fri, 27 Feb 2026 10:26:21 +0000
Message-ID: <493085.c3972066178@nixpkgs.nixlore.dev>
In-Reply-To: <493085@nixpkgs.nixlore.dev>
References: <493085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493085#issuecomment-3972066178
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a good spot to pivot immediate into `bash` after SSH-ing rather that sticking with the original shell? Or is cross-shell compatibility a requirement?

Let me try to force `/bin/sh`, it is guarantee to exist and should avoid those issues. I don't want to make the code work in multiple shell environments, ir is already complicated as it is.
