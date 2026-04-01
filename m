From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: 3.89.0 -> 3.121.0
Date: Wed, 01 Apr 2026 17:09:30 +0000
Message-ID: <505717.c4171618378@nixpkgs.nixlore.dev>
In-Reply-To: <505717@nixpkgs.nixlore.dev>
References: <505717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505717#issuecomment-4171618378
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this PR on one of our local machines, and it seems to be operating as expected (would share a link but it's in a private Buildkite org).

Sample of the output:
```
Apr 01 13:07:30 hostname buildkite-agent[385094]:    _           _ _     _ _    _ _                                _
Apr 01 13:07:30 hostname buildkite-agent[385094]:   | |         (_) |   | | |  (_) |                              | |
Apr 01 13:07:30 hostname buildkite-agent[385094]:   | |__  _   _ _| | __| | | ___| |_ ___    __ _  __ _  ___ _ __ | |_
Apr 01 13:07:30 hostname buildkite-agent[385094]:   | '_ \| | | | | |/ _` | |/ / | __/ _ \  / _` |/ _` |/ _ \ '_ \| __|
Apr 01 13:07:30 hostname buildkite-agent[385094]:   | |_) | |_| | | | (_| |   <| | ||  __/ | (_| | (_| |  __/ | | | |_
Apr 01 13:07:30 hostname buildkite-agent[385094]:   |_.__/ \__,_|_|_|\__,_|_|\_\_|\__\___|  \__,_|\__, |\___|_| |_|\__|
Apr 01 13:07:30 hostname buildkite-agent[385094]:                                                  __/ |
Apr 01 13:07:30 hostname buildkite-agent[385094]:  https://buildkite.com/agent                    |___/
Apr 01 13:07:30 hostname buildkite-agent[385094]:
Apr 01 13:07:30 hostname buildkite-agent[385094]: 2026-04-01 13:07:30 NOTICE Starting buildkite-agent v3.121.0 with PID: 385094
```
