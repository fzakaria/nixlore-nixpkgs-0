From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openscad-unstable: adopt, bump, switch to qt6, cleanup
Date: Mon, 30 Nov 2026 18:23:56 +0000
Message-ID: <593792.c7287790904@nixpkgs.nixlore.dev>
In-Reply-To: <593792@nixpkgs.nixlore.dev>
References: <593792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593792#issuecomment-7287790904
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `Failed to create /homeless-shelter` is all over the tests, so maybe a `writable-tmpdir-as-home.sh` would suffice?
