From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inskape-extensions.applytransforms: disable failing test
Date: Fri, 23 Jan 2026 15:14:17 +0000
Message-ID: <483091.c3790707657@nixpkgs.nixlore.dev>
In-Reply-To: <483091@nixpkgs.nixlore.dev>
References: <483091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483091#issuecomment-3790707657
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just add [`test_inx_file`](https://github.com/Klowner/inkscape-applytransforms/blob/979f98dfe199d25ceecff68a86684b941e703e18/tests/test_applytransform.py#L18) to [`disabledTests`](https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook)?
