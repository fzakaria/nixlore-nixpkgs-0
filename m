From: "nemeott" <nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore-evolution: fix darwin build
Date: Sun, 12 Jul 2026 18:03:16 +0000
Message-ID: <538827.c4952203300@nixpkgs.nixlore.dev>
In-Reply-To: <538827@nixpkgs.nixlore.dev>
References: <538827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538827#issuecomment-4952203300
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried updating my nixpkgs and building MuseScore Evolution but got some errors. Look like Hydra gets the same errors (https://hydra.nixos.org/build/336768166) too. Looks related to #540499, which was resolved by #540304. I figure we can just apply the same changes.

Going to create a new PR for this.
