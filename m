From: "GwendalBeaumont" <GwendalBeaumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Mon, 19 Jan 2026 07:51:35 +0000
Message-ID: <480355.c3766939161@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3766939161
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, as I figured out, this works fine with nixos-25.11 but stops working as soon as you're on unstable. My intuition says something happened to wpa_supplicant between 4fc98df and 5e9a993 but this is only intuition and may not be relevant at all.
