From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/virtualbox-host: drivers missing
Date: Wed, 15 Oct 2025 10:58:30 +0000
Message-ID: <446298.c3405852142@nixpkgs.nixlore.dev>
In-Reply-To: <446298@nixpkgs.nixlore.dev>
References: <446298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446298#issuecomment-3405852142
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like the kvm support is experimental and maintained by a company which has issue tracker [here](https://github.com/cyberus-technology/virtualbox-kvm/issues) - maybe you can ask some questions about your issue there? 

one possibility here is to add documentations to the `enableKvm` options `description` field that explicitly mentions how to add the kernel modules with a code example, if needed 

@Dinth are you motivated to pursue this?
