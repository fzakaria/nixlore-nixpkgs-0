From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.tiered-debug: fix tests with pluggy 1.7, python3Packages.es-client_8: init at 8.19.5, python3Packages.elastic-transport_9: init at 9.2.1, python3Packages.elasticsearch9: init at 9.3.0
Date: Tue, 10 Nov 2026 17:33:46 +0000
Message-ID: <586139.c6774477164@nixpkgs.nixlore.dev>
In-Reply-To: <586139@nixpkgs.nixlore.dev>
References: <586139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586139#issuecomment-6774477164
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `elasticsearch9` and `elastic-transport_9` so that `es-client` builds as well. Pretty much pulled the derivations from fabaff's earlier PR with a few changes.
