From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `$out/skills` vs `$out/share/$pname/skills`
Date: Thu, 06 Aug 2026 13:47:00 +0000
Message-ID: <547426.c5205486349@nixpkgs.nixlore.dev>
In-Reply-To: <547426@nixpkgs.nixlore.dev>
References: <547426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547426#issuecomment-5205486349
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crossfire-arch should not be relevant here, as it just *happens* to contain a directory 
called skills. [It's package definiton](https://github.com/nixos/nixpkgs/blob/43211a59f2231995f4d17ac9a298d6eb44a3f2fd/pkgs/by-name/cr/crossfire-arch/package.nix) makes no reference of any skills.

Same thing with [grafanaPlugins.yesoreyeram-infinity-datasource](https://github.com/nixos/nixpkgs/blob/43211a59f2231995f4d17ac9a298d6eb44a3f2fd/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix#L12).

These are therefore all relevant packages that need to be fixed once this is documented properly:
- [ ] `agent-browser`
- [ ] `context7-mcp`
- [ ] `ctx7`
- [ ] `herdr`
- [ ] `hunk`
- [ ] `nu_scripts`
- [ ] `worktrunk`
