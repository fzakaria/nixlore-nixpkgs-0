From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] various: modernize derivations, remove unnecessary recursiveness
Date: Tue, 11 Nov 2025 21:29:40 +0000
Message-ID: <460756.c3518811609@nixpkgs.nixlore.dev>
In-Reply-To: <460756@nixpkgs.nixlore.dev>
References: <460756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460756#issuecomment-3518811609
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please test if whatstyle still builds, it may not

Looks like it fails because 0.1.6 is not specified in [whatstyle.py](https://github.com/mikr/whatstyle/blob/v0.2.0/whatstyle.py) and [setup.py](https://github.com/mikr/whatstyle/blob/v0.2.0/setup.py) and they've been updated to 0.1.9. I'll update the postPatch to meet this requirement.
