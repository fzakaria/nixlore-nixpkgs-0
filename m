From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nginx: rejects configs which rely on `add_header_inherit`
Date: Mon, 27 Jul 2026 22:30:36 +0000
Message-ID: <546462.c5097507054@nixpkgs.nixlore.dev>
In-Reply-To: <546462@nixpkgs.nixlore.dev>
References: <546462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546462#issuecomment-5097507054
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does setting `services.nginx.validateConfigFile = false` fix the issue for you?

https://search.nixos.org/options?channel=26.05&query=services.nginx.validateConfigFile&type=options
