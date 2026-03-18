From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Add environmentFiles option
Date: Wed, 18 Mar 2026 07:20:48 +0000
Message-ID: <500670.c4080276865@nixpkgs.nixlore.dev>
In-Reply-To: <500670@nixpkgs.nixlore.dev>
References: <500670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500670#issuecomment-4080276865
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rule of thumb is that passing secrets using files is the most optimal, and LoadCredential is usually the best way to do that. It's true we don't currently have any docs for that and that's a shame. However LoadCredential id quite popular among more advanced NixOS users, look it up on nixpkgs or other people's config using GitHub-wide search.
