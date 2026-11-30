From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Mon, 30 Nov 2026 02:21:44 +0000
Message-ID: <595026.c7266938803@nixpkgs.nixlore.dev>
In-Reply-To: <595026@nixpkgs.nixlore.dev>
References: <595026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595026#issuecomment-7266938803
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely it is a download issue. Try building just `davinci-resolve.passthru.davinci.src`, if that doesn’t work then you’ll know it’s a download issue. You can try manually downloading and then `nix-store --add-fixed` (see docs) to get it in the store.
