From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supabase-cli: 2.111.0 -> 2.122.0
Date: Thu, 20 Aug 2026 13:19:30 +0000
Message-ID: <554696.c5356445933@nixpkgs.nixlore.dev>
In-Reply-To: <554696@nixpkgs.nixlore.dev>
References: <554696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554696#issuecomment-5356445933
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554696`
Commit: `128189fb7615fff86cd0a6d7933e931b9c310269`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- supabase-cli

---

supabase-cli
<pre>unpacking source archive /nix/store/cdg73ksy5f3vrkknxyzswp0ychpj90yj-source
source root is source/apps/cli-go
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./.
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
unknown command &quot;completion&quot; for &quot;supabase&quot;
unknown command &quot;completion&quot; for &quot;supabase&quot;
Try rerunning the command with --debug to troubleshoot the error.
unknown command &quot;completion&quot; for &quot;supabase&quot;
Try rerunning the command with --debug to troubleshoot the error.
Try rerunning the command with --debug to troubleshoot the error.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/z61kpswghqvcjkrkh4gg8ncdmpaihmx5-supabase-cli-2.115.0/share/bash-completion/completions/supabase.bash&#x27; does not exist or has zero size</pre>
