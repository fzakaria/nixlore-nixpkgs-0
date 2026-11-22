From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usearch: missing headers
Date: Sun, 22 Nov 2026 18:43:10 +0000
Message-ID: <591729.c7083817063@nixpkgs.nixlore.dev>
In-Reply-To: <591729@nixpkgs.nixlore.dev>
References: <591729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591729#issuecomment-7083817063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not set USEARCH_INSTALL, but that also does not install those headers, only index_dense.hpp. Is that what you are after? Otherwise I think upstream does not support this
