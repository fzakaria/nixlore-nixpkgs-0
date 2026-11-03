From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/tpm2: ensure systemd-pcrextend.socket is pulled in
Date: Tue, 03 Nov 2026 20:43:59 +0000
Message-ID: <582268.c6614981884@nixpkgs.nixlore.dev>
In-Reply-To: <582268@nixpkgs.nixlore.dev>
References: <582268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582268#issuecomment-6614981884
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't referring to that particular part of the oddlama article, since I also don't like the idea behind it, but rather something like binding a LUKS volume key (of a non-root volume) against PCR15 with the root volume's key measured into it.

> Uhh I've not heard of it being used just for the sake of reading tpm2-measure.log before, but I'd be curious to see this.

The [Arch Wiki](https://wiki.archlinux.org/title/Dm-crypt/System_configuration#Pinning_a_LUKS_volume) mentions this, for example. Not sure if that's where it originated, but being as big as it is, I see it echoed in other places as well.
