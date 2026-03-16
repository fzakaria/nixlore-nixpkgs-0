From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.nextcloud.notify_push: push server can't connect to the Nextcloud server
Date: Mon, 16 Mar 2026 10:30:54 +0000
Message-ID: <500282.c4066672270@nixpkgs.nixlore.dev>
In-Reply-To: <500282@nixpkgs.nixlore.dev>
References: <500282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500282#issuecomment-4066672270
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good. 

" how to manage auto-update together with nix_rebuild?"
-> i think you cant' right now. you'd need to for-each loop through output of nextcloud-occ app:list and do an app:update on $each
