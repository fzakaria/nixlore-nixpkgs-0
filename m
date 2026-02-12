From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build scripts_gdb
Date: Thu, 12 Feb 2026 09:11:11 +0000
Message-ID: <432405.c3889658389@nixpkgs.nixlore.dev>
In-Reply-To: <432405@nixpkgs.nixlore.dev>
References: <432405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432405#issuecomment-3889658389
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, very weird, indeed it doesn't seem to be there on c08ce34a7af8ab78e115d8b8baf19477071f073a either. I *have* successfully used this though, and the test flake was pointing to my `linux-enable-gdb` branch (though flake.lock had a commit that I no longer have, so sadly I cannot compare exactly).

> are we just copying from the wrong place?

Or maybe copying 'at the wrong moment'? :eyes:
