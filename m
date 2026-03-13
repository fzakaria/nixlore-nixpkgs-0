From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: komodo
Date: Fri, 13 Mar 2026 16:28:29 +0000
Message-ID: <499492.c4056382349@nixpkgs.nixlore.dev>
In-Reply-To: <499492@nixpkgs.nixlore.dev>
References: <499492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499492#issuecomment-4056382349
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That broke with the upgrade to rustc version 1.92: https://github.com/NixOS/nixpkgs/commit/158939332641e21752961a8d97c1bcd1bf045537

Here is the upstream fix: https://github.com/moghtech/komodo/pull/1122
