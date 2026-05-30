From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn3-25
Date: Sat, 30 May 2026 01:01:13 +0000
Message-ID: <502073.c4581025021@nixpkgs.nixlore.dev>
In-Reply-To: <502073@nixpkgs.nixlore.dev>
References: <502073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502073#issuecomment-4581025021
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrew-isakov 
> The proposed fix looks like a crutch that can completely break off DCO in the future. I think it would be more correct to fix protobuf_33 in openvpn3/package.nix. in wait for openvpn3-26 :)

For what it's worth, the proposed fix got included upstream, so seems safe and stable. https://codeberg.org/OpenVPN/openvpn3-linux/commit/18f19569ce2da673b786c848fe6222ffae1809b6
