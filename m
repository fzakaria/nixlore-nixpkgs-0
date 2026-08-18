From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchFromTangled: init
Date: Tue, 18 Aug 2026 13:26:28 +0000
Message-ID: <551110.c5328832520@nixpkgs.nixlore.dev>
In-Reply-To: <551110@nixpkgs.nixlore.dev>
References: <551110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551110#issuecomment-5328832520
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently nothing except code review forbids a cheeky `fetchFromTangled { did = "tranquil.farm/tranquil-pds"; /* ... */ }`. Should we assert that the DID has a `did:` prefix at some eval time cost, or should we simply not care?
