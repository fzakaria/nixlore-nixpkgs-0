From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plasticscm-client-gui
Date: Sun, 04 Jan 2026 14:50:09 +0000
Message-ID: <476860.c3708151167@nixpkgs.nixlore.dev>
In-Reply-To: <476860@nixpkgs.nixlore.dev>
References: <476860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476860#issuecomment-3708151167
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that the upstream package's signature isn't stable, even according to the official `Packages` metadata (I've archived them [here](https://github.com/musjj/plasticscm-client-metadata)):

```diff
 Filename: ./amd64/plasticscm-client-gui_11.0.16.9791_amd64.deb
-Size: 88595020
-MD5sum: 49540aee9b05de71e4844ffb13c8fe64
-SHA1: 5ba7ea5c8b545de14600a46e053e0b277e11428c
-SHA256: b1269b5b78fd87db8d412c162af007fb70fd9515af31161cb884c3a270fb227c
+Size: 88613428
+MD5sum: 05db142742d64b898fecefbf2f1d4257
+SHA1: f350cfae4ee9c9178428bd4a7eb63c92730fbda9
+SHA256: 7229711aecb963ab7f5089a37b4eb6e6aadfc20369d60a7ba8a0357e93dcc368
 Section: Development
 Priority: optional
 Homepage: http://www.plasticscm.com/
```

This is really annoying. I probably will make an automated mirror of the `.deb` files on GitHub later to fix this.
