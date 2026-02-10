From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-airflow: 3.1.6 -> 3.1.7
Date: Tue, 10 Feb 2026 15:27:08 +0000
Message-ID: <487221.c3878519609@nixpkgs.nixlore.dev>
In-Reply-To: <487221@nixpkgs.nixlore.dev>
References: <487221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487221#issuecomment-3878519609
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther can you please take a look? I modified the update script of `apache-airlfow` to update subpackages' pnpm hashes as well (using `nix-update`), tested on 3.1.6 -> 3.1.7 locally.
