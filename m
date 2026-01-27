From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.plasticscm-client-core: improve eval failure
Date: Tue, 27 Jan 2026 20:28:13 +0000
Message-ID: <474447.c3807382973@nixpkgs.nixlore.dev>
In-Reply-To: <474447@nixpkgs.nixlore.dev>
References: <474447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474447#issuecomment-3807382973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`or null` hides the error where we are here preventing eval completely. If it works, I would go for that instead.
