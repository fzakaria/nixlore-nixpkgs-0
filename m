From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workmux: init at 0.1.184
Date: Fri, 24 Apr 2026 22:37:45 +0000
Message-ID: <511317.c4316817764@nixpkgs.nixlore.dev>
In-Reply-To: <511317@nixpkgs.nixlore.dev>
References: <511317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511317#issuecomment-4316817764
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511317`
Commit: `8690b1241ca402b2367273d4f2e99f6f8407a9bd`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- workmux

---

Error logs: `aarch64-darwin`

workmux
<pre>Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/var/nix/builds/nix-1575-55952618/ in /nix/store/fims01mwsg09g24pz7f6h2z0z9ns5bfy-workmux-0.1.184...
patching script interpreter paths in /nix/store/fims01mwsg09g24pz7f6h2z0z9ns5bfy-workmux-0.1.184
stripping (with command strip and flags -S) in  /nix/store/fims01mwsg09g24pz7f6h2z0z9ns5bfy-workmux-0.1.184/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.1.184 in the output of the command /nix/store/fims01mwsg09g24pz7f6h2z0z9ns5bfy-workmux-0.1.184/bin/workmux --version
Error: Failed to create log directory at /var/empty/.local/state/workmux

Caused by:
    Operation not permitted (os error 1)
Did not find version 0.1.184 in the output of the command /nix/store/fims01mwsg09g24pz7f6h2z0z9ns5bfy-workmux-0.1.184/bin/workmux --help
Error: Failed to create log directory at /var/empty/.local/state/workmux

Caused by:
    Operation not permitted (os error 1)</pre>
