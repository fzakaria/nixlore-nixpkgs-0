From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.8.4 -> 5.9.0
Date: Wed, 25 Mar 2026 11:05:49 +0000
Message-ID: <502646.c4125650370@nixpkgs.nixlore.dev>
In-Reply-To: <502646@nixpkgs.nixlore.dev>
References: <502646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502646#issuecomment-4125650370
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The whole thing stems from this simple package bump apparently causing (mass) rebuilds of all tests, which [after looking at the table in the staging overview](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging) made me think it'd be more appropriate.

Apart from that, I simply do not understand why that happens in the first place and why master wasn't appropriate.
This shouldn't cause all tests to be rebuilt unless I'm missing something.
