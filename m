From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 23.5 -> 25.0
Date: Wed, 22 Oct 2025 21:12:51 +0000
Message-ID: <454283.c3434220774@nixpkgs.nixlore.dev>
In-Reply-To: <454283@nixpkgs.nixlore.dev>
References: <454283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454283#issuecomment-3434220774
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brianmcgee it seems nixos-facter fails to build after this change. Are the fixes already adopted by hwinfo?

I've removed the hwinfo override in nixos-facter and it does succeed to build locally, but I am unsure what changes were made and whether that results in runtime changes.
