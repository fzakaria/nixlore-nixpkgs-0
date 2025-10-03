From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.pydantic: build offline documentation
Date: Fri, 03 Oct 2025 16:59:07 +0000
Message-ID: <448269.c3366468592@nixpkgs.nixlore.dev>
In-Reply-To: <448269@nixpkgs.nixlore.dev>
References: <448269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448269#issuecomment-3366468592
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The inter-document links work poorly over `file:///`, since links do not include "index.html", and every page tries to load non-existent `flarelytics/client.js` and `versions.json`.

Other than that,  looks acceptable when served by local nginx.
