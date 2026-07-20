From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] middleclick: init at 3.2.0
Date: Mon, 20 Jul 2026 13:17:01 +0000
Message-ID: <543327.c5022674029@nixpkgs.nixlore.dev>
In-Reply-To: <543327@nixpkgs.nixlore.dev>
References: <543327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543327#issuecomment-5022674029
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iTerm2 has this in the derivation explaining why it's not built:

> This cannot be built from source as it requires entitlements and for that it needs to be code signed

~~Lulu doesn't have such a note but the fact that it's firewall related makes me think there's a similar issue.~~ Missed it before, looks like it's preserving a "system extension signature", which I assume gives it the ability to do networking/firewall related stuff. Possible I'm misunderstanding though as I'm not as familiar with macOS as I am with Linux. I'm also curious about the reasons other Darwin packages have for using binaries

Is there a specific thing that breaks if this isn't signed?
