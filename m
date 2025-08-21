From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.24.0 -> 0.24.1
Date: Thu, 21 Aug 2025 07:36:06 +0000
Message-ID: <431844.c3209366688@nixpkgs.nixlore.dev>
In-Reply-To: <431844@nixpkgs.nixlore.dev>
References: <431844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431844#issuecomment-3209366688
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage on master, python312Packages.rerun-sdk gets pulled from cache, but 

`nix-build -A python312Packages.rerun-sdk --check` fails with similar error, so maybe something with my setup
