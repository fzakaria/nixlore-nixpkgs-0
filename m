From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chez: unconditional runtime crash on Darwin architectures
Date: Sun, 12 Oct 2025 23:02:46 +0000
Message-ID: <451203.c3395447149@nixpkgs.nixlore.dev>
In-Reply-To: <451203@nixpkgs.nixlore.dev>
References: <451203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451203#issuecomment-3395447149
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mattpolzin If you are willing to, could you try adding `--installabsolute` to the `configureFlags` array in the package.nix file?
