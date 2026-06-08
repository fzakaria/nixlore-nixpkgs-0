From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: 0.7.5 -> 0.8.4
Date: Mon, 08 Jun 2026 14:15:56 +0000
Message-ID: <511744.c4649893833@nixpkgs.nixlore.dev>
In-Reply-To: <511744@nixpkgs.nixlore.dev>
References: <511744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511744#issuecomment-4649893833
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i cant check the runtime stuff currently, but it builds, the nix stuff looks good, so if it runs for someone else without issues i would say this is ready to go

important to note:

the program is typically installed to `/opt` on other distros and as such it expects the static dependencies to be in the same working directory as the binary at runtime, meaning running without issues is a bit more tricky right now.

it might be worth wrapping the binary in future so that it can be run out of the box, though as a breaking change (and that i'm not so familiar with runtime wrappers) i think that's better suited for a separate PR. open to suggestions!
