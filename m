From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.realtime: 2.5.2 -> 2.7.0
Date: Sat, 30 Aug 2025 02:03:36 +0000
Message-ID: <437387.c3238857914@nixpkgs.nixlore.dev>
In-Reply-To: <437387@nixpkgs.nixlore.dev>
References: <437387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437387#issuecomment-3238857914
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437387`
Commit: `7fb5b2dc8caf5d23cbfa8953c4265c3231d49fe5`

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- exegol
- exegol.dist
- python312Packages.supabase
- python312Packages.supabase.dist
- python313Packages.supabase
- python313Packages.supabase.dist

  :white_check_mark: 4 packages built:

- python312Packages.realtime
- python312Packages.realtime.dist
- python313Packages.realtime
- python313Packages.realtime.dist

---

Error logs: `aarch64-linux`

python312Packages.supabase
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/tests.env"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The "poetry.dev-dependencies" section is deprecated and will be removed in a future version. Use "poetry.group.dev.dependencies" instead.
Successfully built supabase-2.16.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for supabase-2.16.0-py3-none-any.whl
  - realtime<2.6.0,>=2.4.0 not satisfied by version 2.7.0</pre>
