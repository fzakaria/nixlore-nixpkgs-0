From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/glance.configFile AND/OR glance.extraConfig
Date: Fri, 01 Aug 2025 00:13:57 +0000
Message-ID: <426790.c3141704591@nixpkgs.nixlore.dev>
In-Reply-To: <426790@nixpkgs.nixlore.dev>
References: <426790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426790#issuecomment-3141704591
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think neither of you understand the purpose of RFC42. Writing configurations in Nix is portable across Nix-powered machines, and I wouldn't say it is clunky considering you have the power of the entire Nix programming language to evaluate your config file based on the output of functions.

This issue is effectively asking Nixpkgs to introduce a regression so users won't have the trouble of porting their configuration files. This is a non-issue as well, as you can just convert the YAML file to JSON, and then use `builtins.fromJSON` in a repl to get a Nix config.
