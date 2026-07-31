From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixieditor: 2.1.1.5->2.1.2.2
Date: Fri, 31 Jul 2026 09:28:03 +0000
Message-ID: <547665.c5141409004@nixpkgs.nixlore.dev>
In-Reply-To: <547665@nixpkgs.nixlore.dev>
References: <547665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547665#issuecomment-5141409004
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a limitation of the dotnet tooling in nix (like it's calculating the deps for the architecture where it's running only). I guess we better mark this package as linux only (for the time being) and notify the dotnet-nix gang.
