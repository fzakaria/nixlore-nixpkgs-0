From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: 4.4.7.28397 -> 5.2.0.31950
Date: Mon, 06 Oct 2025 06:17:20 +0000
Message-ID: <435513.c3370064202@nixpkgs.nixlore.dev>
In-Reply-To: <435513@nixpkgs.nixlore.dev>
References: <435513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435513#issuecomment-3370064202
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

> your package have same problem as, I assume, the original one to mount smb drives you NEED to patch the mount script
> I can commit these changes if it is the right solution
> this fix should also applied to bcompare4

Your changes look good, except:
- `license = licenses.free;` ; license must stay `unfree`
- `x86_64-darwin` `sha256` must be updated

Can you open a new PR when this one will be merged?
