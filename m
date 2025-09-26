From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: 3.5.3 -> 3.6.0
Date: Fri, 26 Sep 2025 08:35:28 +0000
Message-ID: <446267.c3337376245@nixpkgs.nixlore.dev>
In-Reply-To: <446267@nixpkgs.nixlore.dev>
References: <446267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446267#issuecomment-3337376245
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just find it odd that I had to add cunit to the `buildInputs` to make the build pass...

Can you post the `nix log` of the failure when it wasn't present? Someone might be able to work out why.
