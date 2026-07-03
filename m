From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 03 Jul 2026 16:18:31 +0000
Message-ID: <537261.c4877967982@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4877967982
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A friend had a crazy idea ^^.
What about catching all the _file attributes and automatically replacing them using the credential feature (with an option to be able  to turn it off)

Or in a more surgical method, catch only the attributes we now (oidc secret_file, matrix secret_file, secrets key_file, ...) This is work for maintainers, but we have a lot of them !
