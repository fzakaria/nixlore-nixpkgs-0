From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: improve handling of dropped default value for `settings.secret_key`
Date: Mon, 23 Feb 2026 14:00:31 +0000
Message-ID: <492770.c3944947755@nixpkgs.nixlore.dev>
In-Reply-To: <492770@nixpkgs.nixlore.dev>
References: <492770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492770#issuecomment-3944947755
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, although I think it would be nice to mention at least in the release notes that there is currently no way to rotate the secret key without wiping (part of?) the grafana database, and that users unwilling to do that must manually set the key to the old default
