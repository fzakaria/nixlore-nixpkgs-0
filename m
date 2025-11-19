From: "janbaer" <janbaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible-lint: build_failure: outdated dependency - ansible-compat>=25.8.0 not satisfied by version 25.1.5
Date: Wed, 19 Nov 2025 19:28:55 +0000
Message-ID: <460422.c3554305021@nixpkgs.nixlore.dev>
In-Reply-To: <460422@nixpkgs.nixlore.dev>
References: <460422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460422#issuecomment-3554305021
X-GitHub-Login: janbaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is, that the nixos-rebuild is failing because of this issue here, so I have to deactivate the installation of ansible-lint temporary and then of course I don't have this command for my daily workflows. ansible-lint is used in the Git prepush hooks, so I also have to deactivate it there. Looks like a minor build issue here, but has some more negative  side-effects. I also wonder how the stable channel could be broken because of this change here. So would it not be better to revert the changes, so that it can be built again?
