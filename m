From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Fri, 05 Dec 2025 13:37:27 +0000
Message-ID: <466331.r3544769029@nixpkgs.nixlore.dev>
In-Reply-To: <466331@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#pullrequestreview-3544769029
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not tested anything, but overall the approach SGMT.

> To be done for 26.05 (should do this shortly before next release):

If we're going to the trouble of adding warnings, I'd usually expect them to make it into the actual release. That way stable users can benefit from the warnings when they update to 26.05.

Typically, the model is warn on _release x_, then throw on _release y_, then drop the attr in _release z_.
