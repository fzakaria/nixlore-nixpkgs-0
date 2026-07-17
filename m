From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] R: move to pkgs/by-name
Date: Fri, 17 Jul 2026 22:57:08 +0000
Message-ID: <543001.c5008298132@nixpkgs.nixlore.dev>
In-Reply-To: <543001@nixpkgs.nixlore.dev>
References: <543001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543001#issuecomment-5008298132
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW is the `# TODO: split docs into a separate output` still relevant? should I keep it in the package file somewhere?

I think it's fine to lose that. In future we could consider splitting the packages into multiple outputs, maybe when we revisit the wrappers. Totally agree we need to redo those too.
