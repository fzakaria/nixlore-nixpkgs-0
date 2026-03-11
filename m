From: "shuuri-labs" <shuuri-labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 11 Mar 2026 11:01:49 +0000
Message-ID: <487367.c4038404191@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-4038404191
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @debtquity, you're welcome :) 

Two reasons for not making the switch to Traefik just yet: 
- Trying to keep this first PR (my first submission to nixpkgs) reasonable in size 
- Would like to look into adding Caddy support for NetBird's 'permiter' reverse proxy, too - arguably more 'Nix-y' than Traefik and in theory also supports the the TLS passthrough we need (with the help of a plugin)

Definitely not done with the NetBird module after this gets merged, don't worry!
