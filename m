From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Fri, 16 Oct 2026 19:53:10 +0000
Message-ID: <570550.c6223508727@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6223508727
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you can devendor openssl from Julia package

Julia's sources are shipped with all deps included, however they try to keep those up to date. I found commits bumping openssl to 3.5.8 in Julia's 1.12 and 1.13 branches, the latter had a release yesterday which includes this patch #574553
