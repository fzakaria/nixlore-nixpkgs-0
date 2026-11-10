From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: open helper sandbox for per-service u2f and yubico
Date: Tue, 10 Nov 2026 22:01:25 +0000
Message-ID: <585509.r5850156870@nixpkgs.nixlore.dev>
In-Reply-To: <585509@nixpkgs.nixlore.dev>
References: <585509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585509#pullrequestreview-5850156870
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i generally think the diff looks fine but this will break existing configurations for those using the "old" pam setting as far as i understand the pam side of this. so there should be release notes at a minimum, ideally some note for this in the description of `security.pam.{yubico,u2f}.enable`.
