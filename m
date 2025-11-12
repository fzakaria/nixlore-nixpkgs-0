From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typesetter: init at 0.5.0
Date: Wed, 12 Nov 2025 00:02:28 +0000
Message-ID: <460671.c3519261901@nixpkgs.nixlore.dev>
In-Reply-To: <460671@nixpkgs.nixlore.dev>
References: <460671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460671#issuecomment-3519261901
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage why staging-next ? does it depend on something thats not in master ?

Yes, it fails to build with `master`'s versions of `libadwaita` and `gtksourceview5`.
