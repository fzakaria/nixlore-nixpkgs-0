From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.5.3 -> 2.6.2
Date: Sat, 19 Jul 2025 12:22:47 +0000
Message-ID: <426186.c3092323327@nixpkgs.nixlore.dev>
In-Reply-To: <426186@nixpkgs.nixlore.dev>
References: <426186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426186#issuecomment-3092323327
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go: [logs.txt](https://github.com/user-attachments/files/21327779/logs.txt)

I tried to fix this but even adding `gnutls` is not enough after it will be missing
- `p11-kit-1.pc`
- `avahi-client.pc`
- `libtasn1.pc`

**Edit:** To test you will also need #426653
