From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xmlschema: 4.1.0 -> 4.2.0
Date: Sun, 09 Nov 2025 05:58:21 +0000
Message-ID: <452743.c3507557037@nixpkgs.nixlore.dev>
In-Reply-To: <452743@nixpkgs.nixlore.dev>
References: <452743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452743#issuecomment-3507557037
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, this release adds protections against DoS (MAX_SCHEMA_SOURCES, MAX_XML_ELEMENTS, MAX_XML_DEPTH) so I'd consider it as fixing a vulnerability and this PR should be merged soon.
