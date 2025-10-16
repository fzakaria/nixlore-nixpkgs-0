From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 12.1.2 -> 12.2.0
Date: Thu, 16 Oct 2025 14:20:04 +0000
Message-ID: <452556.r3345156829@nixpkgs.nixlore.dev>
In-Reply-To: <452556@nixpkgs.nixlore.dev>
References: <452556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452556#pullrequestreview-3345156829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to sync the dependencies. see [mitmproxy/mitmproxy@`v12.1.2...v12.2.0`#diff-50c86b7ed8](https://github.com/mitmproxy/mitmproxy/compare/v12.1.2...v12.2.0#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711)

passlib can go passlib, also in pythonRelaxDeps and we got a new dependency on bcrypt
