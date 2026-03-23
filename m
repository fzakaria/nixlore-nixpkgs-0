From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak: kc.sh export fails with a stacktrace
Date: Mon, 23 Mar 2026 22:09:29 +0000
Message-ID: <500927.c4114036355@nixpkgs.nixlore.dev>
In-Reply-To: <500927@nixpkgs.nixlore.dev>
References: <500927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500927#issuecomment-4114036355
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@NickCao](https://github.com/NickCao) yep, it works when I'm in that directory. Is that expected behaviour?

It is, since the working directory is constructed at runtime by the nixos module.
