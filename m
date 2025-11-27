From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: update service options to pass secrets via file
Date: Thu, 27 Nov 2025 05:35:40 +0000
Message-ID: <457573.c3584281508@nixpkgs.nixlore.dev>
In-Reply-To: <457573@nixpkgs.nixlore.dev>
References: <457573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457573#issuecomment-3584281508
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `makeOinkConfig` is accessing the removed options and always erroring (#465428). How was this change tested?

EDIT: please review #465502 for the fix
