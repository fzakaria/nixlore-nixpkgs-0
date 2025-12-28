From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.inspection-testing: mark broken in pkgsStatic
Date: Sun, 28 Dec 2025 11:33:26 +0000
Message-ID: <474609.c3694675738@nixpkgs.nixlore.dev>
In-Reply-To: <474609@nixpkgs.nixlore.dev>
References: <474609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474609#issuecomment-3694675738
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loading the plugin requires the same sort of loading which we can’t do for >= 9.6 without external interpreter, so it’s a catch 22.
