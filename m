From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tsidp: add advertiseTags/loginServer options
Date: Wed, 02 Dec 2026 12:02:53 +0000
Message-ID: <596336.c7344766467@nixpkgs.nixlore.dev>
In-Reply-To: <596336@nixpkgs.nixlore.dev>
References: <596336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596336#issuecomment-7344766467
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could use an assertion that all tags start with tag: prefix and that control server url starts with https://

The login-server option is already validated in the upstream source code, and allows http:// urls. As for tags it's more reasonable. Is an assertion better or should it be a `strMatching` rule on the option type?
