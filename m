From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Linux kernels 2025-12-14
Date: Wed, 17 Dec 2025 09:37:30 +0000
Message-ID: <470745.c3664503444@nixpkgs.nixlore.dev>
In-Reply-To: <470745@nixpkgs.nixlore.dev>
References: <470745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470745#issuecomment-3664503444
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: 6.19-rc1 doesn't build with our default config. Fix will likely be in 6.19-rc3. I don't think it's worth working around in Nixpkgs for an rc kernel. https://gitlab.freedesktop.org/drm/rust/kernel/-/commit/3d3352e73a55a4ccf110f8b3419bbe2fbfd8a030
