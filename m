From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magic-wormhole: 0.19.2 -> 0.20.0
Date: Sat, 23 Aug 2025 12:25:03 +0000
Message-ID: <430072.c3216847309@nixpkgs.nixlore.dev>
In-Reply-To: <430072@nixpkgs.nixlore.dev>
References: <430072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430072#issuecomment-3216847309
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430072`
Commit: `a7a7d5d6ecdb620c7e6af945abf79bb65c54a04c`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.magic-wormhole
- python312Packages.magic-wormhole-transit-relay
- python312Packages.magic-wormhole-transit-relay.dist
- python312Packages.magic-wormhole.dist

  :white_check_mark: 4 packages built:

- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
- python313Packages.magic-wormhole-transit-relay
- python313Packages.magic-wormhole-transit-relay.dist

---

Error logs: `aarch64-darwin`

python312Packages.magic-wormhole-transit-relay
<pre>  /nix/var/nix/builds/nix-build-python3.12-magic-wormhole-transit-relay-0.4.0.drv-60716-560148041/magic-wormhole-transit-relay-0.4.0/src/wormhole_transit_relay/test/test_config.py:4: SyntaxWarning: invalid escape sequence '\:'
    PORT = "tcp:4001:interface=\:\:"

src/wormhole_transit_relay/server_tap.py:28
  /nix/var/nix/builds/nix-build-python3.12-magic-wormhole-transit-relay-0.4.0.drv-60716-560148041/magic-wormhole-transit-relay-0.4.0/src/wormhole_transit_relay/server_tap.py:28: SyntaxWarning: invalid escape sequence '\:'
    ("port", "p", "tcp:4001:interface=\:\:", "endpoint to listen on"),

src/wormhole_transit_relay/database.py:4
  /nix/var/nix/builds/nix-build-python3.12-magic-wormhole-transit-relay-0.4.0.drv-60716-560148041/magic-wormhole-transit-relay-0.4.0/src/wormhole_transit_relay/database.py:4: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
    from pkg_resources import resource_string

../../../../../store/ixvfp75y4idhjfzq4rpw0mh70xfjpx79-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/pkg_resources/__init__.py:3146
  /nix/store/ixvfp75y4idhjfzq4rpw0mh70xfjpx79-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/pkg_resources/__init__.py:3146: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('zope')`.
  Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
    declare_namespace(pkg)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/wormhole_transit_relay/test/test_backpressure.py::TransitWebSockets::test_buffer_fills - twisted.internet.defer.TimeoutError: <wormhole_transit_relay.test.test_back...
============= 1 failed, 90 passed, 4 warnings in 120.70s (0:02:00) =============</pre>
