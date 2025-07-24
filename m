From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/meilisearch: harden
Date: Thu, 24 Jul 2025 02:18:12 +0000
Message-ID: <427768.c3111732934@nixpkgs.nixlore.dev>
In-Reply-To: <427768@nixpkgs.nixlore.dev>
References: <427768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427768#issuecomment-3111732934
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking it would just be a constant defining a hashmap so that you could override individual options easily and also there would be several such constants for the most common service types.
This would also enable easy refactoring by just replacing the already set values with the constant.
Just some thoughts.
