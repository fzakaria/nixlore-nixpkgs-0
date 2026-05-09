From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: fix fts_flatcurve linking errors on darwin
Date: Sat, 09 May 2026 11:49:53 +0000
Message-ID: <518214.c4412449823@nixpkgs.nixlore.dev>
In-Reply-To: <518214@nixpkgs.nixlore.dev>
References: <518214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518214#issuecomment-4412449823
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you remove meta.broken with the openssl linker comment, please add to the commit message body that this broke due to sandboxing enabled.
