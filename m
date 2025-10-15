From: "Dinth" <Dinth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/virtualbox-host: drivers missing
Date: Wed, 15 Oct 2025 08:38:07 +0000
Message-ID: <446298.c3405224932@nixpkgs.nixlore.dev>
In-Reply-To: <446298@nixpkgs.nixlore.dev>
References: <446298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446298#issuecomment-3405224932
X-GitHub-Login: Dinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK i think i see the problem, what i dont understand is why it was working fine (with enableKvm option enabled) since i originally set up NixOS until recently. I dont see any recent changes to those lines in the module.
Also im not sure if enableKvm should automatically disable those modules. The fact that one wants to have Virtualbox with Kvm capabilities installed, doesnt necessary mean that all the VMs running on that system must run through KVM.

BTW, I have resolved the issue since i logged the ticket by migrating my machine to KVM, nevertheless my concern  above still stands.
