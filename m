From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: use DynamicUser after 26.05
Date: Mon, 09 Mar 2026 09:41:35 +0000
Message-ID: <494338.c4022452247@nixpkgs.nixlore.dev>
In-Reply-To: <494338@nixpkgs.nixlore.dev>
References: <494338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494338#issuecomment-4022452247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you won't mind breaking these setups to the nixos-unstable users? It won't be too hard for them to workaround the permissions etc.?

DynmaicUser is always pain but making it conditional on stateVersion is just pain in another corner.
