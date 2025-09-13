From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix gives "Response checksums mismatch" fetching from S3 due to aws-sdk-cpp bug
Date: Sat, 13 Sep 2025 21:58:57 +0000
Message-ID: <442740.c3288885627@nixpkgs.nixlore.dev>
In-Reply-To: <442740@nixpkgs.nixlore.dev>
References: <442740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442740#issuecomment-3288885627
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that the issue goes away with a rebuild of nix against aws-sdk-cpp@1.11.615.
