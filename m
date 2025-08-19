From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wyoming-faster-whisper: fails to start do to no usable temp dir
Date: Tue, 19 Aug 2025 10:52:46 +0000
Message-ID: <434939.c3200248803@nixpkgs.nixlore.dev>
In-Reply-To: <434939@nixpkgs.nixlore.dev>
References: <434939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434939#issuecomment-3200248803
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On both setups I have (25.05 and unstable) `PrivateTmp` already defaults to `yes`. Not sure why that isn't the case for you.

```
# systemctl show -P PrivateTmp wyoming-faster-whisper-medium-en.service 
yes
```
