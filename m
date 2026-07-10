From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 10 Jul 2026 15:24:10 +0000
Message-ID: <537261.c4936845500@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4936845500
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So just replacing `$CREDENTIALS_DIRECTORY` by `%d` would be enough ?

Yeah it's enough, I just tested it on my hardware. PR is here
