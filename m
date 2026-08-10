From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/servarr: disable dotnet diagnostic port
Date: Mon, 10 Aug 2026 17:11:23 +0000
Message-ID: <547611.c5243505700@nixpkgs.nixlore.dev>
In-Reply-To: <547611@nixpkgs.nixlore.dev>
References: <547611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547611#issuecomment-5243505700
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be worth noting in the commit body that this also disables the debugger transport and profiler startup load, in addition to the diagnostic IPC port. But it does seem reasonable to me to disable all of these, as the PR currently does, instead of getting more granular.

I'm curious if it would be worth adding this to the servarr `settings-options.nix` instead of writing the same option and comment in 6 files.
