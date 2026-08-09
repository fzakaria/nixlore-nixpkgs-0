From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nsswitch: Resolution of MDNS/LLMNR domain names often returns invalid addresses
Date: Sun, 09 Aug 2026 00:33:48 +0000
Message-ID: <550640.c5229000961@nixpkgs.nixlore.dev>
In-Reply-To: <550640@nixpkgs.nixlore.dev>
References: <550640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550640#issuecomment-5229000961
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, linking to an [email](https://lists.gnu.org/archive/html/guix-devel/2024-02/msg00309.html) where @picnoir was calling for the protocol to be fixed. Linking also to related discussion in https://github.com/twosigma/nsncd/issues/157. An option would be bypassing nscd entirely and writing our own NSS module / protocol... But regardless I'd suggest patching nsncd to filter out link-local addresses in responses to the current version of nscd requests. @picnoir may I bring that upstream?
