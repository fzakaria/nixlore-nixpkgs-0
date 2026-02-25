From: "bakhtiyarneyman" <bakhtiyarneyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frigate: set LIBAVFORMAT_VERSION_MAJOR
Date: Wed, 25 Feb 2026 07:14:58 +0000
Message-ID: <492023.c3957303030@nixpkgs.nixlore.dev>
In-Reply-To: <492023@nixpkgs.nixlore.dev>
References: <492023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492023#issuecomment-3957303030
X-GitHub-Login: bakhtiyarneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The environment var should be for endusers to overwrite. We should focus on replacing the default (`59`) I think. Except it will be annoying to access the config from there 🤔

Can't the users overwrite it with `lib.mkForce`?
