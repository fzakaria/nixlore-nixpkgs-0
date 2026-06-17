From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.git: 2.35pre20260504 -> 2.35pre20260618
Date: Wed, 17 Jun 2026 11:05:21 +0000
Message-ID: <532575.c4729238581@nixpkgs.nixlore.dev>
In-Reply-To: <532575@nixpkgs.nixlore.dev>
References: <532575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532575#issuecomment-4729238581
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the updated patch seem to break other nix versions... maybe its better to write a helper function to modify the nix source with substituteInPlace to comment out unwanted ones
