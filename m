From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: bwrap bind /etc/nixos/ and /etc/xdg/
Date: Fri, 14 Nov 2025 08:49:15 +0000
Message-ID: <457891.c3531639503@nixpkgs.nixlore.dev>
In-Reply-To: <457891@nixpkgs.nixlore.dev>
References: <457891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457891#issuecomment-3531639503
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vscode's workaround was added in https://github.com/NixOS/nixpkgs/pull/206923 @SuperSandro2000 
Not sure why our fhs env will look like that ...? Does it allow any user to modify the config? Why don't we expose as many paths as possible?
