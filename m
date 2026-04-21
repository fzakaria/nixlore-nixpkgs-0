From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-rebuild-ng (darwin, sandbox issue)
Date: Tue, 21 Apr 2026 18:12:26 +0000
Message-ID: <511860.c4290791058@nixpkgs.nixlore.dev>
In-Reply-To: <511860@nixpkgs.nixlore.dev>
References: <511860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511860#issuecomment-4290791058
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie Can you try https://github.com/NixOS/nixpkgs/pull/512154? I still can't reproduce the error but at least an extra mock should avoid calling the real path and should fix your issue.
