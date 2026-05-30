From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Sat, 30 May 2026 20:44:11 +0000
Message-ID: <512018.c4584622146@nixpkgs.nixlore.dev>
In-Reply-To: <512018@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#issuecomment-4584622146
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing how useful `polkit-stdin-agent` is for CI tests and other systemd/polkit adjacent tools, what are your opinions on back-porting that package addition (without all the other changes done here) to 26.05? I would very much like to make use of the nixpkgs version of the package, but that is more complicated if it doesn't exist in stable.
