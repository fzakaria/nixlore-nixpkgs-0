From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-unwrapped: init at 1.19.4
Date: Fri, 17 Jul 2026 16:56:28 +0000
Message-ID: <510892.c5005537885@nixpkgs.nixlore.dev>
In-Reply-To: <510892@nixpkgs.nixlore.dev>
References: <510892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510892#issuecomment-5005537885
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One small issue I stumbled into is that assets are stored both brotli-compressed and uncompressed. Cinny is only stored in uncompressed form and that seems the most sensible to me too.
> 
> It's only a few dozen MiB, so not really a big issue.

Ah, that was intentionally added in https://github.com/SableClient/Sable/commit/f252568ede73b9fdc264d4a0d640094044e4bf35. I don't know how big of a benefit pre-compression has, but at the same time I wouldn't see a benefit in patching it out.
