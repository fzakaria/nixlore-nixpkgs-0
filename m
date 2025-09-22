From: "difrost" <difrost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware regression: MediaTek mt7921e WiFi broken
Date: Mon, 22 Sep 2025 07:53:11 +0000
Message-ID: <444538.c3317421664@nixpkgs.nixlore.dev>
In-Reply-To: <444538@nixpkgs.nixlore.dev>
References: <444538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444538#issuecomment-3317421664
X-GitHub-Login: difrost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the FW upgrade breaks wifi on my Asus Vivobook S16:
```
❯❯ lspci | grep -i wireless
62:00.0 Network controller: MEDIATEK Corp. MT7922 802.11ax PCI Express Wireless Network Adapter
```
