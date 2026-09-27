From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] ocamlPackages.buildDunePackage: split dev output by default
Date: Sun, 27 Sep 2026 11:58:12 +0000
Message-ID: <567354.c5855616845@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354#issuecomment-5855616845
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has been re-opened as #567406 with a human description, and more testing.

@stepbrobd This is tangentially related to the PR you mentioned, but it only trims a very small amount. For example, that change reduce the total closure size of patdiff from 1.6GB to 1.5GB. While this change set reduces it to ~64MB.
