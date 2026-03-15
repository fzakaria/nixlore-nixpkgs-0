From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: init at 0.4.1
Date: Sun, 15 Mar 2026 20:10:00 +0000
Message-ID: <500184.c4063796644@nixpkgs.nixlore.dev>
In-Reply-To: <500184@nixpkgs.nixlore.dev>
References: <500184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500184#issuecomment-4063796644
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage No, you are getting that because zon2nix is very buggy. The generated URLs contain `?ref=` parameters, which you need to manually remove.
