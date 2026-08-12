From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: remove dash from closure if autologinOnce is disabled
Date: Wed, 12 Aug 2026 09:55:43 +0000
Message-ID: <550137.c5265161905@nixpkgs.nixlore.dev>
In-Reply-To: <550137@nixpkgs.nixlore.dev>
References: <550137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550137#issuecomment-5265161905
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We likely just masked that due to it going through the script interpreter which *did* expand the env vars, but the other code paths look very broken to me and this one will break now too....
