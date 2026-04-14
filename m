From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.7.3 -> 2.9.2
Date: Tue, 14 Apr 2026 20:25:27 +0000
Message-ID: <508679.c4246896910@nixpkgs.nixlore.dev>
In-Reply-To: <508679@nixpkgs.nixlore.dev>
References: <508679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508679#issuecomment-4246896910
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Executing versionCheckPhase
Did not find version 2.7.5 in the output of the command /nix/store/c7rvi8klgk389zv47p916lai6fyzlk75-mistral-vibe-2.7.5/bin/vibe --version
Traceback (most recent call last):
  File "{{storeDir}}/bin/.vibe-wrapped", line 6, in <module>
    from vibe.cli.entrypoint import main
  File "{{storeDir}}/lib/python3.13/site-packages/vibe/cli/entrypoint.py", line 11, in <module>
    from vibe.core.agents.models import BuiltinAgentName
  File "{{storeDir}}/lib/python3.13/site-packages/vibe/core/agents/__init__.py", line 3, in <module>
    from vibe.core.agents.manager import AgentManager
  File "{{storeDir}}/lib/python3.13/site-packages/vibe/core/agents/manager.py", line 13, in <module>
    from vibe.core.config.harness_files import get_harness_files_manager
  File "{{storeDir}}/lib/python3.13/site-packages/vibe/core/config/__init__.py", line 3, in <module>
    from vibe.core.config._settings import (
    ...<27 lines>...
    )
  File "{{storeDir}}/lib/python3.13/site-packages/vibe/core/config/_settings.py", line 26, in <module>
    from pydantic_settings.sources.base import deep_update
```
whyyyyyyy......?
