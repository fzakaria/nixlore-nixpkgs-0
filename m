From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-novaclient: 18.11.0 -> 18.12.0
Date: Sat, 28 Feb 2026 12:12:25 +0000
Message-ID: <495178.c3977082872@nixpkgs.nixlore.dev>
In-Reply-To: <495178@nixpkgs.nixlore.dev>
References: <495178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495178#issuecomment-3977082872
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `x86_64-linux`

  :white_check_mark: 5 packages built:

- nixpkgs-manual
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist

## Tests:
```
> nova --version
nova CLI is deprecated and will be removed in a future release
18.12.0

> nova list
+--------------------------------------+------------------+-------------------+------------+-------------+----------------------------------------------+
| ID                                   | Name             | Status            | Task State | Power State | Networks                                     |
+--------------------------------------+------------------+-------------------+------------+-------------+----------------------------------------------+
| 25cd347a-7c11-4479-88fa-d2796de903be | vinetos-l3-tools | SHELVED_OFFLOADED | -          | Shutdown    | ext-net1=37.156.47.144, 2001:1600:16:10::54c |
+--------------------------------------+------------------+-------------------+------------+-------------+----------------------------------------------+
```
