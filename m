From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.20.15 -> 0.21.0
Date: Fri, 15 May 2026 00:07:10 +0000
Message-ID: <520187.c4455720278@nixpkgs.nixlore.dev>
In-Reply-To: <520187@nixpkgs.nixlore.dev>
References: <520187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520187#issuecomment-4455720278
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on {x86_64,aarch64}-linux, tested on x86_64-linux. Everything looks good to me.

I am going to go ahead with merging this now, as whatever is needed from the *package* side works as far as I can tell. However, the headline feature of this release is [snippets](https://docs.vicinae.com/snippets), and those will not yet work. As far as I can tell, those will require a NixOS module with a security wrapper. I personally have no interest in implementing or using this, especially given that the docs request a very very powerful `cap_dac_override+ep` capability. If someone would like this feature, feel free to add/maintain a module, but I don't think there's anything we can/need to do here for that to happen.

@NixOS/nixpkgs-merge-bot merge
