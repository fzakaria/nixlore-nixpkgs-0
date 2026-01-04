From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Sun, 04 Jan 2026 10:35:19 +0000
Message-ID: <471712.c3707955898@nixpkgs.nixlore.dev>
In-Reply-To: <471712@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#issuecomment-3707955898
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If `--smoke-test` passes I have no objections.

Cool, thanks.

> Though I do wonder how it passes considering the OpenROAD and Yosys Python interpreters shouldn't have access to the `click` library according to what I'm seeing here…? Attempting to import either library typically causes an immediate crash with this setup.

I see click in Yosys's package.nix, and grepping through OpenROAD seems to wanting to install it, but I can find no use.
