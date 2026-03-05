From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Thu, 05 Mar 2026 18:37:11 +0000
Message-ID: <496820.c4006930918@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4006930918
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Really not sure why you need a user for that? Just use LoadCredential?
> 
> Just add your secret from sops-nix to the service with LoadCredential and refer it to like so `file:///run/credentials/openbao.service/current_seal_key` in the openbao config

What permissions should I set on the secret file if I don't know which user runs the openbao service?
