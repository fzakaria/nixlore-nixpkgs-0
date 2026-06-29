From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modctl: init at 0.2.2
Date: Mon, 29 Jun 2026 13:20:25 +0000
Message-ID: <534946.c4833060046@nixpkgs.nixlore.dev>
In-Reply-To: <534946@nixpkgs.nixlore.dev>
References: <534946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534946#issuecomment-4833060046
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534946`
Commit: `b5bf4ab5500d97ac2ebe34a546a5755f825e6805`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- modctl

---

modctl
<pre>ok  	github.com/modelpack/modctl/pkg/modelfile	0.568s
ok  	github.com/modelpack/modctl/pkg/modelfile/parser	0.382s
ok  	github.com/modelpack/modctl/pkg/modelprovider	0.444s
ok  	github.com/modelpack/modctl/pkg/modelprovider/huggingface	0.327s
ok  	github.com/modelpack/modctl/pkg/modelprovider/mlflow	0.439s
ok  	github.com/modelpack/modctl/pkg/modelprovider/modelscope	0.313s
ok  	github.com/modelpack/modctl/pkg/source	0.385s
ok  	github.com/modelpack/modctl/pkg/xattr	0.326s
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/var/nix/builds/nix-26081-787463478/ in /nix/store/nrvvgxvdbalijyvyaam2fxlya8cvaxrm-modctl-0.2.2...
patching script interpreter paths in /nix/store/nrvvgxvdbalijyvyaam2fxlya8cvaxrm-modctl-0.2.2
stripping (with command strip and flags -S) in  /nix/store/nrvvgxvdbalijyvyaam2fxlya8cvaxrm-modctl-0.2.2/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.2.2 in the output of the command /nix/store/nrvvgxvdbalijyvyaam2fxlya8cvaxrm-modctl-0.2.2/bin/modctl version
Error: mkdir /var/empty/.modctl: operation not permitted</pre>
