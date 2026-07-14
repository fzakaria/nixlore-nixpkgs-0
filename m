From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briefcase: init at 0.4.4
Date: Tue, 14 Jul 2026 14:06:09 +0000
Message-ID: <534663.c4970091196@nixpkgs.nixlore.dev>
In-Reply-To: <534663@nixpkgs.nixlore.dev>
References: <534663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534663#issuecomment-4970091196
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534663`
Commit: `ca52183867e21dd5db846c9c1bf320e6faa3bf3a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- briefcase (python314Packages.briefcase)
- python313Packages.briefcase

---

briefcase
<pre>adding &#x27;briefcase/platforms/web/__init__.py&#x27;
adding &#x27;briefcase/platforms/web/static.py&#x27;
adding &#x27;briefcase/platforms/windows/__init__.py&#x27;
adding &#x27;briefcase/platforms/windows/app.py&#x27;
adding &#x27;briefcase/platforms/windows/visualstudio.py&#x27;
adding &#x27;briefcase-0.4.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;briefcase-0.4.2.dist-info/METADATA&#x27;
adding &#x27;briefcase-0.4.2.dist-info/WHEEL&#x27;
adding &#x27;briefcase-0.4.2.dist-info/entry_points.txt&#x27;
adding &#x27;briefcase-0.4.2.dist-info/top_level.txt&#x27;
adding &#x27;briefcase-0.4.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built briefcase-0.4.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for briefcase-0.4.2-py3-none-any.whl
  - chardet&lt;6.0 not satisfied by version 6.0.0.post1</pre>
