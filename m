From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: Do not rebuild Navidrome when using plugins, to plugin selector
Date: Sat, 24 Oct 2026 01:35:35 +0000
Message-ID: <570661.c6378243164@nixpkgs.nixlore.dev>
In-Reply-To: <570661@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661#issuecomment-6378243164
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could probably use a test here that includes no plugins. navidrome no longer starts for me because the wrapper doesn't have a share/plugins directory if you don't have any plugins, and navidrome tries to create it and obviously can't.
