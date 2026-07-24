From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 2.1.218 -> 2.1.219
Date: Fri, 24 Jul 2026 22:28:48 +0000
Message-ID: <545319.c5075070685@nixpkgs.nixlore.dev>
In-Reply-To: <545319@nixpkgs.nixlore.dev>
References: <545319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545319#issuecomment-5075070685
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if the package would allow passing `manifest ? lib.importJSON ./manifest.json` in the input, so that it's easy to override when this takes time to propagate.
