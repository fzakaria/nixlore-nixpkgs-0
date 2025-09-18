From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: remove runtime reliance on third party CDNs
Date: Thu, 18 Sep 2025 17:54:13 +0000
Message-ID: <443964.c3308814336@nixpkgs.nixlore.dev>
In-Reply-To: <443964@nixpkgs.nixlore.dev>
References: <443964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443964#issuecomment-3308814336
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, this would mean that you can no longer override the src if those files change. I'm not sure if it's worth finding a solution for that.

An easy solution would be to pass the `static` derivation through a derivation attribute alongside src.
