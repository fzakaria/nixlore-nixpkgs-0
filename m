From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Thu, 16 Apr 2026 18:14:02 +0000
Message-ID: <510662.c4262391360@nixpkgs.nixlore.dev>
In-Reply-To: <510662@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#issuecomment-4262391360
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I think we should keep the python bridge around for a while, the new bridge removes the old style relaybot, making the migration not so frictionless
2. we've always wanted a generic nixos module that works for all of the go bridges, this can be the chance pursuing that.
