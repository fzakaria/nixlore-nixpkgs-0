From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junixsocket{,-native}-common: init at 2.10.1
Date: Wed, 23 Jul 2025 23:56:19 +0000
Message-ID: <427538.c3111511143@nixpkgs.nixlore.dev>
In-Reply-To: <427538@nixpkgs.nixlore.dev>
References: <427538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427538#issuecomment-3111511143
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new packages LGTM, but I don't know about maven packaging. And do we have to unconditionally link them into postgresql_jdbc and keycloak, or can users add these manually to nixos configurations such as `services.keycloak.plugins`?
