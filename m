From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.asyncio-dgram: 2.2.0 -> 3.0.0
Date: Mon, 26 Jan 2026 12:19:29 +0000
Message-ID: <483967.c3799295232@nixpkgs.nixlore.dev>
In-Reply-To: <483967@nixpkgs.nixlore.dev>
References: <483967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483967#issuecomment-3799295232
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483967`
Commit: `7eab10d4130c2fbe91a8fcbf25c2969aee07aae3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.minecraft_server

  :white_check_mark: 17 packages built:

- mcstatus (python313Packages.mcstatus)
- mcstatus.dist (python313Packages.mcstatus.dist)
- python313Packages.aioguardian
- python313Packages.aioguardian.dist
- python313Packages.asyncio-dgram
- python313Packages.asyncio-dgram.dist
- python313Packages.keba-kecontact
- python313Packages.keba-kecontact.dist
- python314Packages.aioguardian
- python314Packages.aioguardian.dist
- python314Packages.asyncio-dgram
- python314Packages.asyncio-dgram.dist
- python314Packages.keba-kecontact
- python314Packages.keba-kecontact.dist
- python314Packages.mcstatus
- python314Packages.mcstatus.dist
- tests.home-assistant-component-tests.guardian

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.minecraft_server
<pre>  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/concurrent/futures/thread.py&quot;, line 59, in run
    result = self.fn(*self.args, **self.kwargs)
  File &quot;/build/source/homeassistant/components/minecraft_server/__init__.py&quot;, line 35, in prevent_dnspython_blocking_operations
    dns.asyncresolver.get_default_resolver()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/422jpfhrcg3aqa77qjng9rrwi6azw1hm-python3.13-dnspython-2.8.0/lib/python3.13/site-packages/dns/asyncresolver.py&quot;, line 269, in get_default_resolver
    reset_default_resolver()
    ~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/422jpfhrcg3aqa77qjng9rrwi6azw1hm-python3.13-dnspython-2.8.0/lib/python3.13/site-packages/dns/asyncresolver.py&quot;, line 282, in reset_default_resolver
    default_resolver = Resolver()
  File &quot;/nix/store/422jpfhrcg3aqa77qjng9rrwi6azw1hm-python3.13-dnspython-2.8.0/lib/python3.13/site-packages/dns/resolver.py&quot;, line 953, in __init__
    self.read_resolv_conf(filename)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/422jpfhrcg3aqa77qjng9rrwi6azw1hm-python3.13-dnspython-2.8.0/lib/python3.13/site-packages/dns/resolver.py&quot;, line 1004, in read_resolv_conf
    raise NoResolverConfiguration(f&quot;cannot open {f}&quot;)
dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
=========================== short test summary info ============================
ERROR tests/components/minecraft_server/test_config_flow.py::test_recovery_java - Failed: Description not found for placeholder `minimum_minecraft_version` i...
ERROR tests/components/minecraft_server/test_config_flow.py::test_recovery_bedrock - Failed: Description not found for placeholder `minimum_minecraft_version` i...
========================= 6 passed, 2 errors in 1.21s ==========================</pre>
