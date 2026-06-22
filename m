From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Mon, 22 Jun 2026 13:10:45 +0000
Message-ID: <533439.r4543982276@nixpkgs.nixlore.dev>
In-Reply-To: <533439@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#pullrequestreview-4543982276
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the comments would profit from more concision and clarity.

Does this change allow us to use and activate `specialisations` in container tests? If so, there should be a test for that and the docs on the (dis)advantages of test containers should be updated in `nixos/doc/manual/development/writing-nixos-tests.section.md`.
