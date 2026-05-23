From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Sat, 23 May 2026 11:40:55 +0000
Message-ID: <428084.c4525197772@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4525197772
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@state-plumber while maybe a stop-gap solution, if the underlying challenge is to make compatibility layers for NixOS services consisting of multiple sets of systemd services (each with their own `pkgs.<package>.passthru.services.<service>`), i had this [poc](https://github.com/NixOS/nixpkgs/pull/506645/changes#diff-57f141e029e6c8477e9d53ff66e4ea541bc8094f525b3480b73289bce2bb4761R177-R200) on doing that for services containing sets of systemd services - which i imagine could be extended to multiple parallel sets using a `concatMapAttrs` passing names to each kind of service.
