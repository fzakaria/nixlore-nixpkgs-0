From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.characteristic: drop
Date: Tue, 20 Jan 2026 16:50:42 +0000
Message-ID: <479867.c3773920326@nixpkgs.nixlore.dev>
In-Reply-To: <479867@nixpkgs.nixlore.dev>
References: <479867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479867#issuecomment-3773920326
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479867`
Commit: `37ebbc1336a1b5d31c559d2a5a61b85642dd3663`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.klein
- python314Packages.klein.dist

  :white_check_mark: 18 packages built:

- buildbot-full (buildbotPackages.buildbot-full)
- buildbot-plugins.badges (buildbotPackages.buildbot-plugins.badges)
- buildbot-plugins.badges.dist (buildbotPackages.buildbot-plugins.badges.dist)
- nox
- nox.dist
- python313Packages.klein
- python313Packages.klein.dist
- python313Packages.tubes
- python313Packages.tubes.dist
- python314Packages.tubes
- python314Packages.tubes.dist
- sylkserver
- sylkserver.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
- tahoe-lafs.man

---

Error logs: `x86_64-linux`

python314Packages.klein
<pre>    self.assertProvides(IHTTPResponse, response)
  File &quot;/nix/store/xzxb8qihzl671mi06c6hq90rpda7myqf-python3.14-klein-24.8.0/lib/python3.14/site-packages/klein/test/_trial.py&quot;, line 34, in assertProvides
    self.fail(f&quot;{obj} does not provide {interface}&quot;)
twisted.trial.unittest.FailTest: FrozenHTTPResponse(status=200, headers=FrozenHTTPHeaders(rawHeaders=()), _body=b&#x27;&#x27;, _state=MessageState(cachedBody=None, fountExhausted=False)) does not provide klein._imessage.IHTTPResponse

klein.test.test_response.FrozenHTTPResponseTests.test_interface
===============================================================================
[FAIL]
Traceback (most recent call last):
  File &quot;/nix/store/xzxb8qihzl671mi06c6hq90rpda7myqf-python3.14-klein-24.8.0/lib/python3.14/site-packages/klein/test/test_message.py&quot;, line 48, in test_interface_message
    cast(TestCase, self).assertProvides(IHTTPMessage, message)
  File &quot;/nix/store/xzxb8qihzl671mi06c6hq90rpda7myqf-python3.14-klein-24.8.0/lib/python3.14/site-packages/klein/test/_trial.py&quot;, line 34, in assertProvides
    self.fail(f&quot;{obj} does not provide {interface}&quot;)
twisted.trial.unittest.FailTest: FrozenHTTPResponse(status=200, headers=FrozenHTTPHeaders(rawHeaders=()), _body=b&#x27;&#x27;, _state=MessageState(cachedBody=None, fountExhausted=False)) does not provide klein._imessage.IHTTPMessage

klein.test.test_response.FrozenHTTPResponseTests.test_interface_message
-------------------------------------------------------------------------------
Ran 246 tests in 0.200s

FAILED (failures=9, successes=237)</pre>
