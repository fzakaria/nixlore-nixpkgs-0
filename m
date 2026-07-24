From: "peterablehmann" <peterablehmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: After/Want network-online.target
Date: Fri, 24 Jul 2026 14:58:09 +0000
Message-ID: <544745.c5071244927@nixpkgs.nixlore.dev>
In-Reply-To: <544745@nixpkgs.nixlore.dev>
References: <544745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544745#issuecomment-5071244927
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed someone might pursue this usecase. In that case Routinator would pull from its stored data. So this would only be an issue on first run.

Also, a routing daemon should tolerate not finding it's rtr server for some time so this is a non issue. The operator must ensure that his router gets network connectivity before needing RPKI data else his router would never come online without giving it some kickstart data.
