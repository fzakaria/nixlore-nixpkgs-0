From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamrs-pro: 2.47.1 -> 2.52.0
Date: Mon, 20 Jul 2026 23:14:26 +0000
Message-ID: <510471.c5028160990@nixpkgs.nixlore.dev>
In-Reply-To: <510471@nixpkgs.nixlore.dev>
References: <510471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510471#issuecomment-5028160990
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510471`
Commit: `570ffe5a882bc32c06001c89afd57de11409397e`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- hamrs-pro

---

hamrs-pro
<pre>Alternate Streams: 5106
Alternate Streams Size: 7333423
Size:       678656605
Compressed: 195980700
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1783383097 of file &quot;./HAMRS
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: missing destination file operand after &#x27;/nix/store/k503ymn6kfv8fp8iyq9za4l5y37h5lpc-hamrs-pro-2.52.0/Applications&#x27;
Try &#x27;cp --help&#x27; for more information.</pre>
