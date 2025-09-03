From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpaw: mark as broken on aarch64-darwin
Date: Wed, 03 Sep 2025 17:21:43 +0000
Message-ID: <438998.c3250121062@nixpkgs.nixlore.dev>
In-Reply-To: <438998@nixpkgs.nixlore.dev>
References: <438998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438998#issuecomment-3250121062
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally on Darwin it’s best to use absolute paths directly when loading the library, rather than RPATHs.
