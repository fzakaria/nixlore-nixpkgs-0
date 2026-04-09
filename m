From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bio-gappa: fix build with gcc15
Date: Thu, 09 Apr 2026 10:45:54 +0000
Message-ID: <508269.c4213531347@nixpkgs.nixlore.dev>
In-Reply-To: <508269@nixpkgs.nixlore.dev>
References: <508269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508269#issuecomment-4213531347
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508269`
Commit: [`cf1b4b1e2a58babbb3ed9d795e6ad69705de693a`](https://github.com/NixOS/nixpkgs/commit/cf1b4b1e2a58babbb3ed9d795e6ad69705de693a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf1b4b1e2a58babbb3ed9d795e6ad69705de693a..pull/508269/head))
Merge: [`6a594300c67fc4a38c316761b4cb1c17fd768806`](https://github.com/NixOS/nixpkgs/commit/6a594300c67fc4a38c316761b4cb1c17fd768806)

Logs: https://github.com/wishstudio/nixpkgs-review-gha/actions/runs/24183798515

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bio-gappa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bio-gappa

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- bio-gappa

---

Error logs: `x86_64-darwin`

bio-gappa
<pre>[100%] Built target gappa
buildPhase completed in 4 minutes 58 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-33921-3393220911/ in /nix/store/0gs3ly4wfycxh18dxrkfiidg35gcjlda-bio-gappa-0.9.0...
patching script interpreter paths in /nix/store/0gs3ly4wfycxh18dxrkfiidg35gcjlda-bio-gappa-0.9.0
stripping (with command strip and flags -S) in  /nix/store/0gs3ly4wfycxh18dxrkfiidg35gcjlda-bio-gappa-0.9.0/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.9.0 in the output of the command /nix/store/0gs3ly4wfycxh18dxrkfiidg35gcjlda-bio-gappa-0.9.0/bin/gappa --version
dyld[44289]: Library not loaded: /libz.1.dylib
  Referenced from: &lt;18CCA0C1-C102-3065-9E62-2A575920E1E2&gt; {{storeDir}}/bin/gappa
  Reason: tried: &#x27;/libz.1.dylib&#x27; (no such file)
Did not find version 0.9.0 in the output of the command /nix/store/0gs3ly4wfycxh18dxrkfiidg35gcjlda-bio-gappa-0.9.0/bin/gappa --help
dyld[44350]: Library not loaded: /libz.1.dylib
  Referenced from: &lt;18CCA0C1-C102-3065-9E62-2A575920E1E2&gt; {{storeDir}}/bin/gappa
  Reason: tried: &#x27;/libz.1.dylib&#x27; (no such file)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- bio-gappa

---

Error logs: `aarch64-darwin`

bio-gappa
<pre>[100%] Built target gappa
buildPhase completed in 1 minutes 55 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-5304-4229540741/ in /nix/store/zp89fpyb2kvb2p4i14m3234b1ynaydjb-bio-gappa-0.9.0...
patching script interpreter paths in /nix/store/zp89fpyb2kvb2p4i14m3234b1ynaydjb-bio-gappa-0.9.0
stripping (with command strip and flags -S) in  /nix/store/zp89fpyb2kvb2p4i14m3234b1ynaydjb-bio-gappa-0.9.0/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.9.0 in the output of the command /nix/store/zp89fpyb2kvb2p4i14m3234b1ynaydjb-bio-gappa-0.9.0/bin/gappa --version
dyld[8753]: Library not loaded: /libz.1.dylib
  Referenced from: &lt;FE0E093F-AA5C-3BE4-8789-2ABBB44B03C2&gt; {{storeDir}}/bin/gappa
  Reason: tried: &#x27;/libz.1.dylib&#x27; (no such file)
Did not find version 0.9.0 in the output of the command /nix/store/zp89fpyb2kvb2p4i14m3234b1ynaydjb-bio-gappa-0.9.0/bin/gappa --help
dyld[8759]: Library not loaded: /libz.1.dylib
  Referenced from: &lt;FE0E093F-AA5C-3BE4-8789-2ABBB44B03C2&gt; {{storeDir}}/bin/gappa
  Reason: tried: &#x27;/libz.1.dylib&#x27; (no such file)</pre>
