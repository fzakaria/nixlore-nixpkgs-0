From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.surt: 0.3.1 -> 0.3.0
Date: Fri, 12 Sep 2025 21:20:02 +0000
Message-ID: <442256.c3286848425@nixpkgs.nixlore.dev>
In-Reply-To: <442256@nixpkgs.nixlore.dev>
References: <442256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442256#issuecomment-3286848425
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to add a "null" `updateScript` that does nothing?

Add the magic comment `# nixpkgs-update: no auto update`
