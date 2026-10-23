From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: make assembly independent of store hardlinks
Date: Fri, 23 Oct 2026 02:00:34 +0000
Message-ID: <572581.c6355581403@nixpkgs.nixlore.dev>
In-Reply-To: <572581@nixpkgs.nixlore.dev>
References: <572581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572581#issuecomment-6355581403
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try `-hardlinks off` with xorriso 1.5.8.pl02, before `-as mkisofs`, but the hardlinked and independently copied inputs still produced different images.
