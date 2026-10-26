From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gotop
Date: Mon, 26 Oct 2026 21:45:42 +0000
Message-ID: <579403.c6428089803@nixpkgs.nixlore.dev>
In-Reply-To: <579403@nixpkgs.nixlore.dev>
References: <579403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579403#issuecomment-6428089803
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

manpage creation happens in goopt, which includes the current time here: https://github.com/droundy/goopt/blob/48d6390ad4d19add7307a279e1bc89b689216321/goopt.go#L571-L572
