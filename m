From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.{lix_2_93,git}.perl-bindings: init
Date: Fri, 10 Oct 2025 18:57:59 +0000
Message-ID: <435681.c3391869314@nixpkgs.nixlore.dev>
In-Reply-To: <435681@nixpkgs.nixlore.dev>
References: <435681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435681#issuecomment-3391869314
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right, the reason this change has stalled out is mostly that the perl bindings have no known use case inside nixpkgs given that the actual api got changed on both sides by cppnix, which we were treating as a stable ossified api that might be compatible without doing anything special, but were proven incorrect. our Hydra tends to be developed against out of tree lix packaging on main so it's not reliant on this change.
