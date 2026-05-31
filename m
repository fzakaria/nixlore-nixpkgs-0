From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.43.0 -> 0.44.1
Date: Sun, 31 May 2026 20:35:45 +0000
Message-ID: <525473.c4588005930@nixpkgs.nixlore.dev>
In-Reply-To: <525473@nixpkgs.nixlore.dev>
References: <525473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525473#issuecomment-4588005930
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be better to add `/nix/store` to the `trustedPrefixes` list for wider compatibility?
> 
> ---
> 
> Ah, I missed the earlier discussion about `/nix/store`.
> That said, it's just a simple prefix check, no directory traversal anyway.

Ah OK, as long as it doesn't traverse directories it should be fine. Let's add it then.
