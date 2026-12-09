From: "kevinastone" <kevinastone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sofka: init at 0.43.0
Date: Wed, 09 Dec 2026 04:13:11 +0000
Message-ID: <588717.c7540080564@nixpkgs.nixlore.dev>
In-Reply-To: <588717@nixpkgs.nixlore.dev>
References: <588717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588717#issuecomment-7540080564
X-GitHub-Login: kevinastone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to include `__darwinAllowLocalNetworking = true;` to address that aarch64-darwin sandbox failure in nixpkgs-review.
