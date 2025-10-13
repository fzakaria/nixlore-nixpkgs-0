From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan2: drop
Date: Mon, 13 Oct 2025 19:51:36 +0000
Message-ID: <446190.c3398868640@nixpkgs.nixlore.dev>
In-Reply-To: <446190@nixpkgs.nixlore.dev>
References: <446190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446190#issuecomment-3398868640
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When removing botan2 we should also convert botan to `pkgs/by-name`, naming it `botan` and making `botan3` an alias for `botan`.
