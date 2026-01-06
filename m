From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.scenedetect: 0.6.6 -> 0.6.7.1
Date: Tue, 06 Jan 2026 15:44:05 +0000
Message-ID: <477042.c3715200273@nixpkgs.nixlore.dev>
In-Reply-To: <477042@nixpkgs.nixlore.dev>
References: <477042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477042#issuecomment-3715200273
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477042`
Commit: `2751090ed274f5e4417a4947100ba80c2d5df8e0`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.scenedetect
- python313Packages.scenedetect.dist
- python314Packages.scenedetect
- python314Packages.scenedetect.dist

---

Error logs: `x86_64-linux`

python313Packages.scenedetect
<pre>adding &#x27;scenedetect/detectors/adaptive_detector.py&#x27;
adding &#x27;scenedetect/detectors/content_detector.py&#x27;
adding &#x27;scenedetect/detectors/hash_detector.py&#x27;
adding &#x27;scenedetect/detectors/histogram_detector.py&#x27;
adding &#x27;scenedetect/detectors/threshold_detector.py&#x27;
adding &#x27;scenedetect-0.6.7.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;scenedetect-0.6.7.1.dist-info/METADATA&#x27;
adding &#x27;scenedetect-0.6.7.1.dist-info/WHEEL&#x27;
adding &#x27;scenedetect-0.6.7.1.dist-info/entry_points.txt&#x27;
adding &#x27;scenedetect-0.6.7.1.dist-info/top_level.txt&#x27;
adding &#x27;scenedetect-0.6.7.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built scenedetect-0.6.7.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for scenedetect-0.6.7.1-py3-none-any.whl
  - click&lt;8.3.0,~=8.0 not satisfied by version 8.3.1</pre>
