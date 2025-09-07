From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junixsocket{,-native}-common: init at 2.10.1
Date: Sun, 07 Sep 2025 15:13:31 +0000
Message-ID: <427538.c3263842719@nixpkgs.nixlore.dev>
In-Reply-To: <427538@nixpkgs.nixlore.dev>
References: <427538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427538#issuecomment-3263842719
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Infinidoge @NickCao Do you have any decision on that topic? Should I reduce my PR, or should we keep the out-of-the-box unix socket support for all postgresql-jdbc consumers and keycloak.
> 
> I'd say let's leave the out-of-the-box unix socket support for later.

Okay! Since junixsocket has been accepted by now, I've created the other two PRs building on that:

* https://github.com/NixOS/nixpkgs/pull/440965
* https://github.com/NixOS/nixpkgs/pull/440968
