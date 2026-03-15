From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: Missing dependency causes Windows Build Support to fail installing
Date: Sun, 15 Mar 2026 21:24:04 +0000
Message-ID: <500218.c4063919484@nixpkgs.nixlore.dev>
In-Reply-To: <500218@nixpkgs.nixlore.dev>
References: <500218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500218#issuecomment-4063919484
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just verified my finding by running unityhub in a nix shell with 7z being present, and this does indeed fix this issue.
