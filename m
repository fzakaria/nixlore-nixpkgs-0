From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regrippy: 2.0.1 -> 2.0.2
Date: Sat, 18 Oct 2025 19:48:39 +0000
Message-ID: <453131.c3418768371@nixpkgs.nixlore.dev>
In-Reply-To: <453131@nixpkgs.nixlore.dev>
References: <453131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453131#issuecomment-3418768371
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-453131]$ regrippy 
Traceback (most recent call last):
  File "/nix/store/48g2vlx803c9kr2x3l65z3xxsh1q9fcp-regrippy-2.0.2/bin/.regrippy-wrapped", line 352, in <module>
    main()
    ~~~~^^
  File "/nix/store/48g2vlx803c9kr2x3l65z3xxsh1q9fcp-regrippy-2.0.2/bin/.regrippy-wrapped", line 318, in main
    plugin = load_plugin(plugin_name)
  File "/nix/store/48g2vlx803c9kr2x3l65z3xxsh1q9fcp-regrippy-2.0.2/bin/.regrippy-wrapped", line 219, in load_plugin
    raise ValueError(f"No such plugin: {plugin_name}")
ValueError: No such plugin: regrippy
```
