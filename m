From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: do not define gtk_modules in darwin
Date: Thu, 23 Oct 2025 10:26:18 +0000
Message-ID: <454842.c3436194125@nixpkgs.nixlore.dev>
In-Reply-To: <454842@nixpkgs.nixlore.dev>
References: <454842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454842#issuecomment-3436194125
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting crashes after running Firefox 144.0, but this seems unrelated to this change since someone tested the fixed `libcanberra-gtk3` from `staging` and is getting the same issues: https://github.com/NixOS/nixpkgs/issues/451884#issuecomment-3421567482.
