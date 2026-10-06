From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Tue, 06 Oct 2026 09:46:29 +0000
Message-ID: <569767.c6013649165@nixpkgs.nixlore.dev>
In-Reply-To: <569767@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767#issuecomment-6013649165
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
[nix-shell:~/.cache/nixpkgs-review/pr-569767-1/nixpkgs]$ nix shell --impure --expr 'let pkgs = import ./. { }; in pkgs.python313.withPackages (ps: [ ps.vllm ps.vllm-tt-plugin ])'

[julm@makemake:~/.cache/nixpkgs-review/pr-569767-1/nixpkgs]$ vllm --version | grep -F -- '- tt -> vllm_tt_plugin.entrypoints:platform_plugin'
INFO 10-06 11:45:43 [__init__.py:54] - tt -> vllm_tt_plugin.entrypoints:platform_plugin
```
