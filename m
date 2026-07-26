From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.22.8 -> 2.0.6
Date: Sun, 26 Jul 2026 03:28:26 +0000
Message-ID: <543611.c5081795537@nixpkgs.nixlore.dev>
In-Reply-To: <543611@nixpkgs.nixlore.dev>
References: <543611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543611#issuecomment-5081795537
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed a small quirk with there being a 5 second delay to launch. Seems that the information logs comes from this `umu` [change](https://github.com/Open-Wine-Components/umu-launcher/pull/633/changes).
```
[umu.umu_run:405] INFO: Failed to find bus name com.steampowered.Appfd7c1090a7cc282dad73809d476a8551 (retry 1)
[umu.umu_run:405] INFO: Failed to find bus name com.steampowered.Appfd7c1090a7cc282dad73809d476a8551 (retry 2)
[umu.umu_run:405] INFO: Failed to find bus name com.steampowered.Appfd7c1090a7cc282dad73809d476a8551 (retry 3)
[umu.umu_run:405] INFO: Failed to find bus name com.steampowered.Appfd7c1090a7cc282dad73809d476a8551 (retry 4)
[umu.umu_run:405] INFO: Failed to find bus name com.steampowered.Appfd7c1090a7cc282dad73809d476a8551 (retry 5)
```
