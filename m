From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Wed, 04 Mar 2026 06:09:20 +0000
Message-ID: <469315.c3995532545@nixpkgs.nixlore.dev>
In-Reply-To: <469315@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#issuecomment-3995532545
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh that explains the difference then. I was only testing with this patch, not combining it with the chromium one. There should be no conflicts to worry about then, since the chromium patch removes all reference to the /etc/brave/*.
> 
> Did you want to roll your branch back to the previous commit to bring back the other options? I don't really have a preference on the extra settings, my stuff is all under `chromium.extraOpts` today anyway, which I'll just rename after this patch lands.

Not really because this way as it is, is better for us and the users - its simple, understandable and easy to manage - I'm happy with it, even if we re-introduce the older options its just going to make things complex for us to handle anyway :)
