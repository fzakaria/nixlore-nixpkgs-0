From: "zacharyarnaise" <zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.3.2 -> 1.4.1
Date: Tue, 05 May 2026 18:03:16 +0000
Message-ID: <516152.c4381771958@nixpkgs.nixlore.dev>
In-Reply-To: <516152@nixpkgs.nixlore.dev>
References: <516152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516152#issuecomment-4381771958
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't get the zon2nix to work (even if I fixed the generated deps.nix zig still tries to access the internet when building ly). I used another way to fetch and build the dependencies. Let me know if there's a better way, I'd be happy to improve this PR :)

As far as I'm concerned it should not be a big deal, `jcollie/zon2nix` is used by other packages ([ghostty](https://github.com/NixOS/nixpkgs/blob/ad88f12aa9d8aad03df3dd85fcbf914c7355dce7/pkgs/by-name/gh/ghostty/deps.nix#L1) to name one).
