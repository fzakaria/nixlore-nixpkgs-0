From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperpyyaml: mark broken for ruamel-yaml 0.19
Date: Sat, 28 Feb 2026 05:31:53 +0000
Message-ID: <493996.r3870106748@nixpkgs.nixlore.dev>
In-Reply-To: <493996@nixpkgs.nixlore.dev>
References: <493996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493996#pullrequestreview-3870106748
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's rather set
```nix
meta.broken = lib.versionAtLeast ruamel-yaml.version "0.19";
```
and link to https://github.com/speechbrain/HyperPyYAML/pull/32
