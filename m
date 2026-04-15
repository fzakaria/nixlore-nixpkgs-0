From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywal16: 3.8.14 -> 3.8.15
Date: Wed, 15 Apr 2026 20:55:42 +0000
Message-ID: <510166.c4255405605@nixpkgs.nixlore.dev>
In-Reply-To: <510166@nixpkgs.nixlore.dev>
References: <510166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510166#issuecomment-4255405605
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao Can I ask why this was closed? It is a separate package from the one under the `python3Packages` namespace. If we should only keep one of them around, the code allowing for alternative backends should be merged into the `python3Packages` version and one of the packages dropped. In the meantime it seems like it would be a good idea to keep this package updated.

Also, is there a policy about whether we should keep a package both in `by-name` and `python-modules`? I see that [beets](https://search.nixos.org/packages?channel=25.11&include_modular_service_options=1&include_nixos_options=1&query=beets) is in both. The only precedent I found was [this](https://github.com/NixOS/nixpkgs/pull/239291) draft pr which focuses splitting out libraries (I think).
