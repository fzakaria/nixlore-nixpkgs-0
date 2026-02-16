From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.viaggiatreno-ha: init at 0.2.4
Date: Mon, 16 Feb 2026 17:40:09 +0000
Message-ID: <491098.c3909746797@nixpkgs.nixlore.dev>
In-Reply-To: <491098@nixpkgs.nixlore.dev>
References: <491098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491098#issuecomment-3909746797
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491098`
Commit: [`7fdc1344ae86d496658f6f49bfe902146dd19783`](https://github.com/NixOS/nixpkgs/commit/7fdc1344ae86d496658f6f49bfe902146dd19783) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fdc1344ae86d496658f6f49bfe902146dd19783..pull/491098/head))
Merge: [`be6c2beb20787ed368f3e07d22a61f0e1c237b58`](https://github.com/NixOS/nixpkgs/commit/be6c2beb20787ed368f3e07d22a61f0e1c237b58)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/22072389945

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.viaggiatreno-ha
- python313Packages.viaggiatreno-ha.dist
- python314Packages.viaggiatreno-ha
- python314Packages.viaggiatreno-ha.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.viaggiatreno-ha
- python313Packages.viaggiatreno-ha.dist
- python314Packages.viaggiatreno-ha
- python314Packages.viaggiatreno-ha.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.viaggiatreno-ha
- python313Packages.viaggiatreno-ha.dist
- python314Packages.viaggiatreno-ha
- python314Packages.viaggiatreno-ha.dist

---

Error logs: `x86_64-darwin`

python313Packages.viaggiatreno-ha
<pre>  File &quot;/nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/lib/python3.13/unittest/async_case.py&quot;, line 108, in _callAsync
    return self._asyncioRunner.run(
  File &quot;/nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/lib/python3.13/asyncio/runners.py&quot;, line 118, in run
    return self._loop.run_until_complete(task)
  File &quot;/nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/lib/python3.13/asyncio/base_events.py&quot;, line 712, in run_until_complete
    self.run_forever()
  File &quot;/nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/lib/python3.13/asyncio/base_events.py&quot;, line 683, in run_forever
    self._run_once()
  File &quot;/nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/lib/python3.13/asyncio/base_events.py&quot;, line 2042, in _run_once
    handle._run()
  File &quot;/nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/lib/python3.13/asyncio/events.py&quot;, line 89, in _run
    self._context.run(self._callback, *self._args)
  File &quot;/nix/store/1cxyhfiyvs6ivba5mjdvsfhypvdix3pc-python3.13-aiohttp-3.13.3/lib/python3.13/site-packages/aiohttp/test_utils.py&quot;, line 552, in asyncSetUp
    return await self.setUpAsync()
  File &quot;/nix/store/1cxyhfiyvs6ivba5mjdvsfhypvdix3pc-python3.13-aiohttp-3.13.3/lib/python3.13/site-packages/aiohttp/test_utils.py&quot;, line 557, in setUpAsync
    self.client = await self.get_client(self.server)
  File &quot;/nix/store/1cxyhfiyvs6ivba5mjdvsfhypvdix3pc-python3.13-aiohttp-3.13.3/lib/python3.13/site-packages/aiohttp/test_utils.py&quot;, line 573, in get_client
    return TestClient(server, loop=self.loop)
  File &quot;/nix/store/1cxyhfiyvs6ivba5mjdvsfhypvdix3pc-python3.13-aiohttp-3.13.3/lib/python3.13/site-packages/aiohttp/test_utils.py&quot;, line 315, in __init__
    self._session = ClientSession(loop=loop, cookie_jar=cookie_jar, **kwargs)</pre>

python314Packages.viaggiatreno-ha
<pre>  File &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/unittest/async_case.py&quot;, line 120, in _callAsync
    return self._asyncioRunner.run(
  File &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/asyncio/runners.py&quot;, line 127, in run
    return self._loop.run_until_complete(task)
  File &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/asyncio/base_events.py&quot;, line 706, in run_until_complete
    self.run_forever()
  File &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/asyncio/base_events.py&quot;, line 677, in run_forever
    self._run_once()
  File &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/asyncio/base_events.py&quot;, line 2038, in _run_once
    handle._run()
  File &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/asyncio/events.py&quot;, line 94, in _run
    self._context.run(self._callback, *self._args)
  File &quot;/nix/store/6gkxw7spizxv7lsy5dk8as6bd4vwm4bi-python3.14-aiohttp-3.13.3/lib/python3.14/site-packages/aiohttp/test_utils.py&quot;, line 552, in asyncSetUp
    return await self.setUpAsync()
  File &quot;/nix/store/6gkxw7spizxv7lsy5dk8as6bd4vwm4bi-python3.14-aiohttp-3.13.3/lib/python3.14/site-packages/aiohttp/test_utils.py&quot;, line 557, in setUpAsync
    self.client = await self.get_client(self.server)
  File &quot;/nix/store/6gkxw7spizxv7lsy5dk8as6bd4vwm4bi-python3.14-aiohttp-3.13.3/lib/python3.14/site-packages/aiohttp/test_utils.py&quot;, line 573, in get_client
    return TestClient(server, loop=self.loop)
  File &quot;/nix/store/6gkxw7spizxv7lsy5dk8as6bd4vwm4bi-python3.14-aiohttp-3.13.3/lib/python3.14/site-packages/aiohttp/test_utils.py&quot;, line 315, in __init__
    self._session = ClientSession(loop=loop, cookie_jar=cookie_jar, **kwargs)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.viaggiatreno-ha
- python313Packages.viaggiatreno-ha.dist
- python314Packages.viaggiatreno-ha
- python314Packages.viaggiatreno-ha.dist

---

Error logs: `aarch64-darwin`

python313Packages.viaggiatreno-ha
<pre>  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/unittest/async_case.py&quot;, line 108, in _callAsync
    return self._asyncioRunner.run(
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/asyncio/runners.py&quot;, line 118, in run
    return self._loop.run_until_complete(task)
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/asyncio/base_events.py&quot;, line 712, in run_until_complete
    self.run_forever()
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/asyncio/base_events.py&quot;, line 683, in run_forever
    self._run_once()
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/asyncio/base_events.py&quot;, line 2042, in _run_once
    handle._run()
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/asyncio/events.py&quot;, line 89, in _run
    self._context.run(self._callback, *self._args)
  File &quot;/nix/store/dr90bb3pj24xa0pp3hbp5frjbkfy63h0-python3.13-aiohttp-3.13.3/lib/python3.13/site-packages/aiohttp/test_utils.py&quot;, line 552, in asyncSetUp
    return await self.setUpAsync()
  File &quot;/nix/store/dr90bb3pj24xa0pp3hbp5frjbkfy63h0-python3.13-aiohttp-3.13.3/lib/python3.13/site-packages/aiohttp/test_utils.py&quot;, line 557, in setUpAsync
    self.client = await self.get_client(self.server)
  File &quot;/nix/store/dr90bb3pj24xa0pp3hbp5frjbkfy63h0-python3.13-aiohttp-3.13.3/lib/python3.13/site-packages/aiohttp/test_utils.py&quot;, line 573, in get_client
    return TestClient(server, loop=self.loop)
  File &quot;/nix/store/dr90bb3pj24xa0pp3hbp5frjbkfy63h0-python3.13-aiohttp-3.13.3/lib/python3.13/site-packages/aiohttp/test_utils.py&quot;, line 315, in __init__
    self._session = ClientSession(loop=loop, cookie_jar=cookie_jar, **kwargs)</pre>

python314Packages.viaggiatreno-ha
<pre>  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/unittest/async_case.py&quot;, line 120, in _callAsync
    return self._asyncioRunner.run(
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/asyncio/runners.py&quot;, line 127, in run
    return self._loop.run_until_complete(task)
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/asyncio/base_events.py&quot;, line 706, in run_until_complete
    self.run_forever()
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/asyncio/base_events.py&quot;, line 677, in run_forever
    self._run_once()
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/asyncio/base_events.py&quot;, line 2038, in _run_once
    handle._run()
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/asyncio/events.py&quot;, line 94, in _run
    self._context.run(self._callback, *self._args)
  File &quot;/nix/store/mbzm5qmvi7hndx77g4ni4a16g2pdr8l1-python3.14-aiohttp-3.13.3/lib/python3.14/site-packages/aiohttp/test_utils.py&quot;, line 552, in asyncSetUp
    return await self.setUpAsync()
  File &quot;/nix/store/mbzm5qmvi7hndx77g4ni4a16g2pdr8l1-python3.14-aiohttp-3.13.3/lib/python3.14/site-packages/aiohttp/test_utils.py&quot;, line 557, in setUpAsync
    self.client = await self.get_client(self.server)
  File &quot;/nix/store/mbzm5qmvi7hndx77g4ni4a16g2pdr8l1-python3.14-aiohttp-3.13.3/lib/python3.14/site-packages/aiohttp/test_utils.py&quot;, line 573, in get_client
    return TestClient(server, loop=self.loop)
  File &quot;/nix/store/mbzm5qmvi7hndx77g4ni4a16g2pdr8l1-python3.14-aiohttp-3.13.3/lib/python3.14/site-packages/aiohttp/test_utils.py&quot;, line 315, in __init__
    self._session = ClientSession(loop=loop, cookie_jar=cookie_jar, **kwargs)</pre>
