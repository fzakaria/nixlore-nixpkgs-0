From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade firefox-syncserver to 0.22.1 and expose PostgreSQL support
Date: Tue, 07 Apr 2026 02:29:22 +0000
Message-ID: <507460.c4196106212@nixpkgs.nixlore.dev>
In-Reply-To: <507460@nixpkgs.nixlore.dev>
References: <507460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507460#issuecomment-4196106212
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s complaining that I declared the package in `./all-packages.nix` to reference the different variants. Some review on whether the chosen approach for declaring the variants is OK to begin with would be appreciated.
