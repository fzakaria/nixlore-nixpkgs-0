From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokete: 0.9.1 -> 0.9.2
Date: Thu, 28 Aug 2025 18:58:40 +0000
Message-ID: <437886.r3166145001@nixpkgs.nixlore.dev>
In-Reply-To: <437886@nixpkgs.nixlore.dev>
References: <437886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437886#pullrequestreview-3166145001
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after choosing a name and clicking through the first few dialogue lines I get a `ModuleNotFoundError`

```
File "/nix/store/16maagid3bk7m0snjb80x33265m5b7kn-pokete-0.9.2/share/pokete/pokete_classes/audio.py", line 20, in audio_fn
import playsound
ModuleNotFoundError: No module named 'playsound'
```
