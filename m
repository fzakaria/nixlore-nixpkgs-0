From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: rework env handling in process.run_wrapper
Date: Mon, 02 Mar 2026 05:37:21 +0000
Message-ID: <493085.c3982246893@nixpkgs.nixlore.dev>
In-Reply-To: <493085@nixpkgs.nixlore.dev>
References: <493085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493085#issuecomment-3982246893
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me try to force `/bin/sh`, it is guarantee to exist and should avoid those issues. I don't want to make the code work in multiple shell environments, ir is already complicated as it is.

Wondering if the fix has been implemented? nixos-rebuild-ng fails with the same error for me because I use fish as the default shell.
