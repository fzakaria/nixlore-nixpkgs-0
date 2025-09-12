From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lldap: File permissions problem for the new required `ldap_user_pass_file` option
Date: Fri, 12 Sep 2025 10:03:08 +0000
Message-ID: <438857.c3284640156@nixpkgs.nixlore.dev>
In-Reply-To: <438857@nixpkgs.nixlore.dev>
References: <438857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438857#issuecomment-3284640156
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sweenu this is how I use it https://github.com/ibizaman/selfhostblocks/blob/main/modules/blocks/lldap.nix#L375

So I do create the the lldap user but I do not unset DynamicUser. I agree with you this shouldn’t work. I’m actually not sure how it’s working right now 😅
