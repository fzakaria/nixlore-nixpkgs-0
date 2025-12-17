From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: 1.103.1 -> 1.106.3
Date: Wed, 17 Dec 2025 03:01:25 +0000
Message-ID: <471541.c3663419043@nixpkgs.nixlore.dev>
In-Reply-To: <471541@nixpkgs.nixlore.dev>
References: <471541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471541#issuecomment-3663419043
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous npm cache handling turned out to be faulty, so we're now keeping one cache per `package.json`.

see https://github.com/NixOS/nixpkgs/issues/471535
