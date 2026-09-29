From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: 0.1.21 -> 0.2.55, switch upstream to maintained gixy-ng fork (take 2)
Date: Tue, 29 Sep 2026 06:19:04 +0000
Message-ID: <568119.r5348461827@nixpkgs.nixlore.dev>
In-Reply-To: <568119@nixpkgs.nixlore.dev>
References: <568119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568119#pullrequestreview-5348461827
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Rejecting this for now for multiple reasons

- You don't follow our contribution guide, by (likely) spitting out a LLM generated PR description instead of following our template. You also don't acknowledge our AI policy by that.
- You are based on an very old nixpkgs revision, so old even that CI breaks.
- Your fork of gixy doesn't seem matured enoguh to me, when it already starts to break internally on such tests. I'd at least like to see the development of the fork over some more time. 
  - Your fork of gixy seems to be LLM-created and of lower quality than we expect for such a core component
- Building `nixosTests.nginx.nodes.webserver.system.build.toplevel` is not how NixOS Tests can be run in Nixpkgs. You need to build `nixosTests.nginx`. In addition to the super old revision of Nixpkgs this PR is based on, I'm not convinced that this won't break.
