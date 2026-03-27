From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Fri, 27 Mar 2026 08:04:18 +0000
Message-ID: <493089.rc2999553717@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.884591ea2fd8@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.884591ea2fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2999553717
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-certifi/default.nix b/pkgs/development/python-modules/types-certifi/default.nix

Have you tried `fetchFromGitHub` instead?
If it doesn't work, just leave a comment above `src = ` explaining the reason for choosing `fetchPypi`.
