From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc: bluraylib changes break aacs
Date: Fri, 12 Jun 2026 22:03:28 +0000
Message-ID: <491989.c4695795391@nixpkgs.nixlore.dev>
In-Reply-To: <491989@nixpkgs.nixlore.dev>
References: <491989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491989#issuecomment-4695795391
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just took up VLC and was looking through issues I will look into this I did a quick test and looking at the linked PR it seems libbluray is propagating libaacs through but VLC isn't picking it up so I just need to get it in buildInputs and do a patchelf for the rpath and it should find it I will run this through the paces and hopefully get a PR going once I confirm
