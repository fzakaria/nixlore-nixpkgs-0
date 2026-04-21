From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.7.3 -> 2.9.2
Date: Tue, 21 Apr 2026 17:01:55 +0000
Message-ID: <508679.c4290385209@nixpkgs.nixlore.dev>
In-Reply-To: <508679@nixpkgs.nixlore.dev>
References: <508679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508679#issuecomment-4290385209
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508679`
Commit: `2ec3cf57d4647b740b59897246bd0645888b0c6b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mistral-vibe
- mistral-vibe.dist

---

Error logs: `x86_64-linux`

mistral-vibe
<pre>  File &quot;{{storeDir}}/lib/python3.13/site-packages/vibe/core/config/_settings.py&quot;, line 26, in &lt;module&gt;
    from pydantic_settings.sources.base import deep_update
ImportError: cannot import name &#x27;deep_update&#x27; from &#x27;pydantic_settings.sources.base&#x27; ({{storeDir}}/lib/python3.13/site-packages/pydantic_settings/sources/base.py)
Did not find version 2.8.1 in the output of the command /nix/store/aq0gry83l1jzvkdxzzba8a8s0crgmyy3-mistral-vibe-2.8.1/bin/vibe --help
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.vibe-wrapped&quot;, line 6, in &lt;module&gt;
    from vibe.cli.entrypoint import main
  File &quot;{{storeDir}}/lib/python3.13/site-packages/vibe/cli/entrypoint.py&quot;, line 11, in &lt;module&gt;
    from vibe.core.agents.models import BuiltinAgentName
  File &quot;{{storeDir}}/lib/python3.13/site-packages/vibe/core/agents/__init__.py&quot;, line 3, in &lt;module&gt;
    from vibe.core.agents.manager import AgentManager
  File &quot;{{storeDir}}/lib/python3.13/site-packages/vibe/core/agents/manager.py&quot;, line 13, in &lt;module&gt;
    from vibe.core.config.harness_files import get_harness_files_manager
  File &quot;{{storeDir}}/lib/python3.13/site-packages/vibe/core/config/__init__.py&quot;, line 3, in &lt;module&gt;
    from vibe.core.config._settings import (
    ...&lt;27 lines&gt;...
    )
  File &quot;{{storeDir}}/lib/python3.13/site-packages/vibe/core/config/_settings.py&quot;, line 26, in &lt;module&gt;
    from pydantic_settings.sources.base import deep_update
ImportError: cannot import name &#x27;deep_update&#x27; from &#x27;pydantic_settings.sources.base&#x27; ({{storeDir}}/lib/python3.13/site-packages/pydantic_settings/sources/base.py)</pre>
