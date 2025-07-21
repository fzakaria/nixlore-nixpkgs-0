From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alertmanager-ntfy: improve documentation about topic option
Date: Mon, 21 Jul 2025 14:06:22 +0000
Message-ID: <426956.c3096929245@nixpkgs.nixlore.dev>
In-Reply-To: <426956@nixpkgs.nixlore.dev>
References: <426956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426956#issuecomment-3096929245
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't need to remove the option to use a secret via `extraConfigFiles`, the latter should always override the values in `settings`. Imo it would make more sense to make this behavior more explicit in the documentation and tell the user to set `topic` to the empty string for example, if they want to use a secret here. This way we wouldn't have to remove the entire option from the documentation.
