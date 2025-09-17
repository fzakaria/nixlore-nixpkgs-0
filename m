From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: mark broken
Date: Wed, 17 Sep 2025 17:58:57 +0000
Message-ID: <443806.r3235621320@nixpkgs.nixlore.dev>
In-Reply-To: <443806@nixpkgs.nixlore.dev>
References: <443806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443806#pullrequestreview-3235621320
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with this decision. But it would be good to have an alternative systemd FIDO2 test. I'm pretty sure there are many ones using it (including me) and it would be terrible to break accidentally, eg. during [systemd update](https://github.com/NixOS/nixpkgs/pull/427968).
