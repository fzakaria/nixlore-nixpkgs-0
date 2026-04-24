From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamrs-pro: 2.47.1 -> 2.52.0
Date: Fri, 24 Apr 2026 15:18:31 +0000
Message-ID: <510471.c4314255838@nixpkgs.nixlore.dev>
In-Reply-To: <510471@nixpkgs.nixlore.dev>
References: <510471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510471#issuecomment-4314255838
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510471`
Commit: `0f0ddf38cbddaf3c11980c8aa5a2cde08f75011d`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- hamrs-pro

---

Error logs: `aarch64-darwin`

hamrs-pro
<pre>Alternate Streams: 216
Alternate Streams Size: 671799
Size:       649819847
Compressed: 189531589
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1776437392 of file &quot;./HAMRS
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
cp: missing destination file operand after &#x27;/nix/store/4l5rn58ngqfzpjb5q95rsqmjbafdsy9r-hamrs-pro-2.48.1/Applications&#x27;
Try &#x27;cp --help&#x27; for more information.</pre>
