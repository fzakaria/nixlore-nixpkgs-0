From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nspawn-container: move sandbox workarounds to testing module
Date: Tue, 06 Oct 2026 17:23:02 +0000
Message-ID: <560992.r5432172754@nixpkgs.nixlore.dev>
In-Reply-To: <560992@nixpkgs.nixlore.dev>
References: <560992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560992#pullrequestreview-5432172754
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking fine for me.

@kmein @tfc do you have feelings on this being used outsidfe of the test-driver context?
I'm not opposed since that's also done for qemu-vm.nix, just making sure we share the same view on how this is being used inside the maintainer-team :)
