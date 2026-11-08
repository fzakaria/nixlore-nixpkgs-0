From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient-frontend: init at 2.0.1
Date: Sun, 08 Nov 2026 21:49:00 +0000
Message-ID: <579641.c6727587653@nixpkgs.nixlore.dev>
In-Reply-To: <579641@nixpkgs.nixlore.dev>
References: <579641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579641#issuecomment-6727587653
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This could have been left in place with
> 
> pkgs/by-name/gr/gradient-server/package.nix
> 
> ```nix
> { gradient }: gradient.passthru.frontend
> ```

I think this good practice? https://github.com/NixOS/nixpkgs/pull/579682#issuecomment-6455086785
