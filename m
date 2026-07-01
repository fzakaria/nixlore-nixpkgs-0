From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nspawn: `switch-to-configuration` fails (status 4/NOPERMISSION) in nspawn tests
Date: Wed, 01 Jul 2026 18:56:37 +0000
Message-ID: <533438.c4859122547@nixpkgs.nixlore.dev>
In-Reply-To: <533438@nixpkgs.nixlore.dev>
References: <533438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533438#issuecomment-4859122547
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just do `security.enableWrappers = false;`
