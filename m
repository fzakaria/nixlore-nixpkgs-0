From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: change to global installation
Date: Fri, 15 Aug 2025 13:13:30 +0000
Message-ID: <432510.r3123825715@nixpkgs.nixlore.dev>
In-Reply-To: <432510@nixpkgs.nixlore.dev>
References: <432510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432510#pullrequestreview-3123825715
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It seems that we can just use `XDG_DATA_HOME` to change data dir in global installation mode. Can we simply remove the globalInstall option and make global installation the only mode available?
