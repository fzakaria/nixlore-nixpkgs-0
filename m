From: "epireyn" <epireyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nodejs 20 EOL
Date: Fri, 08 May 2026 15:27:48 +0000
Message-ID: <515284.c4407627895@nixpkgs.nixlore.dev>
In-Reply-To: <515284@nixpkgs.nixlore.dev>
References: <515284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515284#issuecomment-4407627895
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e-search has been dropped alongside KF5 support ([db0a717](https://github.com/NixOS/nixpkgs/commit/db0a71717be408244fdf36864333e8e1768e39eb)).

lemmy-ui has never pinned the version as far as I can see (https://github.com/NixOS/nixpkgs/blame/master/pkgs/servers/web-apps/lemmy/ui.nix#L5).

matrix-appservice-discord doesn't seem to be maintained anymore, last commit from 3 years ago. It must either be patched for compatibility with nodejs > 20 or dropped.
