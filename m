From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-escape-string
Date: Sun, 01 Feb 2026 22:49:31 +0000
Message-ID: <485828.c3832202497@nixpkgs.nixlore.dev>
In-Reply-To: <485828@nixpkgs.nixlore.dev>
References: <485828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485828#issuecomment-3832202497
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrt to `''\` escaping. Is the intention to stop supporting that? That is the documented way to escape any character (though `''${` is more concise).
