From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lr2oraja-endlessdream: init at 0.3.0
Date: Thu, 23 Oct 2025 15:42:31 +0000
Message-ID: <454874.c3437726393@nixpkgs.nixlore.dev>
In-Reply-To: <454874@nixpkgs.nixlore.dev>
References: <454874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454874#issuecomment-3437726393
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454874`
Commit: [`8e8ba93a06b7ae7b9e938a0f5723be1f9663b065`](https://github.com/NixOS/nixpkgs/commit/8e8ba93a06b7ae7b9e938a0f5723be1f9663b065) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e8ba93a06b7ae7b9e938a0f5723be1f9663b065..pull/454874/head))
Merge: [`6dd36f3b8e113cc56bfef4fdf6b2e3acf18f2a7a`](https://github.com/NixOS/nixpkgs/commit/6dd36f3b8e113cc56bfef4fdf6b2e3acf18f2a7a)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18752607171

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- lr2oraja-endlessdream
- lr2oraja-endlessdream-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- lr2oraja-endlessdream
- lr2oraja-endlessdream-unwrapped

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- lr2oraja-endlessdream
- lr2oraja-endlessdream-unwrapped

---

Error logs: `x86_64-darwin`

lr2oraja-endlessdream-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/psfix9w412g6qz6zca3k65iakgjdl361-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/build/nix-8537-946315790/tmp.IRFMSE9KtU /nix/build/nix-8537-946315790/source
Traceback (most recent call last):
  File &quot;/nix/store/q1zm9gjb8fc079al8v33rk8b39rh95k9-python3.13-ephemeral-port-reserve-1.1.4/bin/.ephemeral-port-reserve-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/q1zm9gjb8fc079al8v33rk8b39rh95k9-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py&quot;, line 56, in main
    port = reserve(*argv[1:])
  File &quot;/nix/store/q1zm9gjb8fc079al8v33rk8b39rh95k9-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py&quot;, line 33, in reserve
    s.bind((ip, port))
    ~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- lr2oraja-endlessdream
- lr2oraja-endlessdream-unwrapped

---

Error logs: `aarch64-darwin`

lr2oraja-endlessdream-unwrapped
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/psfix9w412g6qz6zca3k65iakgjdl361-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/build/nix-5682-2775054398/tmp.K1qTqM16i2 /nix/build/nix-5682-2775054398/source
Traceback (most recent call last):
  File &quot;/nix/store/nvskfcsymyyqm431xkyn52aphsxrx3ds-python3.13-ephemeral-port-reserve-1.1.4/bin/.ephemeral-port-reserve-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/nvskfcsymyyqm431xkyn52aphsxrx3ds-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py&quot;, line 56, in main
    port = reserve(*argv[1:])
  File &quot;/nix/store/nvskfcsymyyqm431xkyn52aphsxrx3ds-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py&quot;, line 33, in reserve
    s.bind((ip, port))
    ~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>
