From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: use `fetchzip` instead of `fetchurl` for fetching zips?
Date: Tue, 10 Mar 2026 14:50:56 +0000
Message-ID: <498552.c4032022127@nixpkgs.nixlore.dev>
In-Reply-To: <498552@nixpkgs.nixlore.dev>
References: <498552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498552#issuecomment-4032022127
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rough thoughs i have on this topic: The intended use case of `fetchzip` is to be used in cases where the downloaded archive does not have a stable hash and thus uses the unpacked content of the downloaded archive (Note: works for all kinds of archives, not only zips). The main reason I prefer `fetchurl` is that it makes it easier to compare the hash with upstream, other distros, and other 3rd parties.
