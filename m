From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/forgejo: can't setup admin account
Date: Sun, 19 Oct 2025 08:49:01 +0000
Message-ID: <453463.c3419432795@nixpkgs.nixlore.dev>
In-Reply-To: <453463@nixpkgs.nixlore.dev>
References: <453463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453463#issuecomment-3419432795
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mistake. When using the `services.forgejo.useWizard = False` default option, the first registered user becomes the admin account; you just can't name that account "admin".
