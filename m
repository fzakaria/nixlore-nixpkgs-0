From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest_libre: mark as broken
Date: Wed, 01 Oct 2025 09:06:54 +0000
Message-ID: <447562.c3355414253@nixpkgs.nixlore.dev>
In-Reply-To: <447562@nixpkgs.nixlore.dev>
References: <447562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447562#issuecomment-3355414253
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not really that, though. The "blobs" Libre is removing aren't kernel code, they're device firmware, and GNU's position on this is that "firmware is only bad when dynamically loaded", so devices with firmware pre-burned on them are fine, but loading a firmware from the OS isn't, somehow, despite the latter giving you objectively more freedom.
