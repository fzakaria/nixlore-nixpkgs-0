From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goofcord: 1.7.1 -> 2.2.0
Date: Thu, 12 Feb 2026 02:56:36 +0000
Message-ID: <487177.c3888389420@nixpkgs.nixlore.dev>
In-Reply-To: <487177@nixpkgs.nixlore.dev>
References: <487177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487177#issuecomment-3888389420
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems fine to me, will other packages be able to use venbind and venmic as well, just to be discord client agnostic. Also anything that the developer of Goofcord that can make your life easier with maintaining this?

The problem isn’t Goofcord itself. Instead, it’s Venmic, which seems to have most of the dependencies that we need to vendor and manage. It looks like Goofcord developers expected prebuilt Venmic and Venbind, so they didn’t pay much attention about us building those addons on our own, which is fair enough.
