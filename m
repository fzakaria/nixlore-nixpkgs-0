From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: Creates Broken Desktop Entry
Date: Tue, 18 Aug 2026 15:07:05 +0000
Message-ID: <551204.c5330110651@nixpkgs.nixlore.dev>
In-Reply-To: <551204@nixpkgs.nixlore.dev>
References: <551204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551204#issuecomment-5330110651
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changing this line to:
> 
> ```
> Exec=/run/current-system/sw/bin/linphone %u
> ```
> 
> Makes the `.desktop` work.

* A side note, but we avoid hardcoding paths when possible in desktop files: https://github.com/NixOS/nixpkgs/issues/308324. Of course if we're removing it then that no longer applies.
