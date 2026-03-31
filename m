From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] processing: Use jogl from nixpkgs
Date: Tue, 31 Mar 2026 13:48:05 +0000
Message-ID: <502018.c4162781243@nixpkgs.nixlore.dev>
In-Reply-To: <502018@nixpkgs.nixlore.dev>
References: <502018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502018#issuecomment-4162781243
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just took another look at this and realized we're not actually fetching the other packages from nixpkgs itself. We're fetching them from maven directly, which shouldn't be needed anymore. ~~Only exception is JNA, which perhaps we could move over to the nixpkgs package?~~ The rest can simply be removed from package.nix.
