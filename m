From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/account-utils: Error message displayed on login
Date: Wed, 19 Aug 2026 15:29:33 +0000
Message-ID: <554085.c5344316817@nixpkgs.nixlore.dev>
In-Reply-To: <554085@nixpkgs.nixlore.dev>
References: <554085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554085#issuecomment-5344316817
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be that pwaccessd is using the systemd_homed nss module, which is synthesizing a `struct passwd` from the UserDB JSON, but isn’t synthesizing the shadow struct.
