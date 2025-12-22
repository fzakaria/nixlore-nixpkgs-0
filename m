From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scion: remove activation script
Date: Mon, 22 Dec 2025 15:23:58 +0000
Message-ID: <473319.r3604503284@nixpkgs.nixlore.dev>
In-Reply-To: <473319@nixpkgs.nixlore.dev>
References: <473319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473319#pullrequestreview-3604503284
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If this passes integration tests then sure, but the dispatcher is deprecated anyway and we should probably find ways to test whether the applications we have in nixpkgs have a dependency on it, such as by making new VM tests that test those applications.

Reviewed-by: MatthewCroughan <MatthewCroughan@users.noreply.github.com>
