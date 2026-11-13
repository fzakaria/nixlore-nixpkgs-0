From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: open helper sandbox for per-service u2f and yubico
Date: Fri, 13 Nov 2026 15:29:08 +0000
Message-ID: <585509.r5893735455@nixpkgs.nixlore.dev>
In-Reply-To: <585509@nixpkgs.nixlore.dev>
References: <585509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585509#pullrequestreview-5893735455
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I just realized that the change will actually not break anything as `security.pam.services.<name>.u2f.enable` etc follow the toplevel config by default. so this is fine.
having a release note is still good though

Reviewed-by: zimward <zimward@users.noreply.github.com>
