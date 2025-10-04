From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtcreator: added function to compose package with plugins
Date: Sat, 04 Oct 2025 07:50:56 +0000
Message-ID: <438322.c3368002880@nixpkgs.nixlore.dev>
In-Reply-To: <438322@nixpkgs.nixlore.dev>
References: <438322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438322#issuecomment-3368002880
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should really be a wrapper on the package itself, not a NixOS module. See e.g. `python3.withPackages` etc for prior art.
