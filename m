From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycelium: 0.6.1 -> 0.7.1
Date: Fri, 26 Sep 2025 18:04:11 +0000
Message-ID: <446413.c3339890215@nixpkgs.nixlore.dev>
In-Reply-To: <446413@nixpkgs.nixlore.dev>
References: <446413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446413#issuecomment-3339890215
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably check the NixOS module:

```
This release changes the default location of the private key used to derive the local IP address. If you upgrade to this version and want to keep your IP/subnet, and don't set the -k/--key-file flag, move your key file to the new default location or add the flag pointing to your existing key file.
```
