From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: unityhub-fhs-env causes font rendering issues
Date: Wed, 27 Aug 2025 09:01:14 +0000
Message-ID: <437455.c3227380889@nixpkgs.nixlore.dev>
In-Reply-To: <437455@nixpkgs.nixlore.dev>
References: <437455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437455#issuecomment-3227380889
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the issue is a regression caused by https://github.com/NixOS/nixpkgs/commit/c278dfd3e770e97bc5448be9dd253cff9c3455cf

Removing those packages from the fhs env resolves the issue
