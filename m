From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libphonenumber: downgrade deprecated-declarations errors to warnings
Date: Sat, 14 Mar 2026 11:30:33 +0000
Message-ID: <499321.c4060328810@nixpkgs.nixlore.dev>
In-Reply-To: <499321@nixpkgs.nixlore.dev>
References: <499321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499321#issuecomment-4060328810
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it could. I elected to go with this because matching upstream generally seems like a good approach to avoiding any potential future issues if the abseil version is still supported (which it is), but I'm happy to switch to that instead if that would be preferable.
