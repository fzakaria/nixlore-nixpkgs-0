From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.13-chromadb-1.0.12
Date: Wed, 23 Jul 2025 21:53:16 +0000
Message-ID: <427878.c3110409210@nixpkgs.nixlore.dev>
In-Reply-To: <427878@nixpkgs.nixlore.dev>
References: <427878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427878#issuecomment-3110409210
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Were you running nixpkgs-review, perhaps? There's a known issue where building the python 3.12 and 3.13 versions simultaneously can trigger this. (Similar contention happens to quite a few python packages.)
