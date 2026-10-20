From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-primehack: 1.0.8 -> 1.0.9
Date: Tue, 20 Oct 2026 07:15:06 +0000
Message-ID: <576258.c6285533545@nixpkgs.nixlore.dev>
In-Reply-To: <576258@nixpkgs.nixlore.dev>
References: <576258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576258#issuecomment-6285533545
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I saw it recommended by K900 for the millennium package, and if I remember correctly, I've seen it in a few other places in nixpkgs. But more than happy know what you've got!

In that case you only overrode the parts that are not very prone to break: `pname` and `meta`.

Here, you're overriding `src` & friends, so you have to be much more careful
