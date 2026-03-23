From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn3-25
Date: Mon, 23 Mar 2026 04:22:53 +0000
Message-ID: <502073.c4107885058@nixpkgs.nixlore.dev>
In-Reply-To: <502073@nixpkgs.nixlore.dev>
References: <502073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502073#issuecomment-4107885058
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm missing something and that this could break functionality in the future, in my opinion, it seems better to allow protobuf to get updated and have to fix a potential issue with a patch, rather than pinning protobuf arbitrarily and knowing this will break in a future version and maybe have to make this patch anyways then.
