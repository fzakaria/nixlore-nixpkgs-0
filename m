From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxv: 0.1.4 -> 0.6.1
Date: Tue, 04 Aug 2026 23:17:04 +0000
Message-ID: <514996.c5185660938@nixpkgs.nixlore.dev>
In-Reply-To: <514996@nixpkgs.nixlore.dev>
References: <514996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514996#issuecomment-5185660938
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as obsolete. master is now at 0.7.0 (#548600), and #549272 bumps it to 0.7.1.

This PR also targets a pre-0.6.0 base, so merging it would have reintroduced the `fetchSubmodules = true` that was dropped in 0.6.0 when the vestigial nixpkgs submodule was removed upstream.

Thanks r-ryantm.
