From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: allow easily overriding manifest
Date: Sat, 25 Jul 2026 08:06:08 +0000
Message-ID: <545424.c5077632415@nixpkgs.nixlore.dev>
In-Reply-To: <545424@nixpkgs.nixlore.dev>
References: <545424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545424#issuecomment-5077632415
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using this hack: https://github.com/vincentbernat/homemanager-configuration/commit/7b7b4101aa8af909f57bae12da288b772007614e. Your solution is nicer as it does not create a second patched copy of nixpkgs and you don't need to compute the hashes for the patches, but on the other hand, you don't know when you can remove your override.
