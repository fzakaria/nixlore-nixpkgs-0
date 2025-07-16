From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-python-libraries: script doesn't work when cwd is not update.nix's nixpkgs
Date: Wed, 16 Jul 2025 16:10:29 +0000
Message-ID: <425826.c3079310624@nixpkgs.nixlore.dev>
In-Reply-To: <425826@nixpkgs.nixlore.dev>
References: <425826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425826#issuecomment-3079310624
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context: the reason to do this is to avoid having to recompile any dependencies that might not be cached in `master`. The `updateScript` might be a bit outdated but that's a sacrifice I'm willing to make.
