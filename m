From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: fix `yosys-config` shebang
Date: Wed, 02 Sep 2026 11:14:14 +0000
Message-ID: <559059.r5088854389@nixpkgs.nixlore.dev>
In-Reply-To: <559059@nixpkgs.nixlore.dev>
References: <559059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559059#pullrequestreview-5088854389
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM — root cause confirmed: configure_file copies the shebang from misc/yosys-config.in verbatim, so patching it in postPatch is the right fix. Built it locally; yosys-config gets a correct shebang and runs fine. Approving.

Reviewed-by: gonsolo <gonsolo@users.noreply.github.com>
