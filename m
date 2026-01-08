From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: add license to be in complaince
Date: Thu, 08 Jan 2026 10:37:23 +0000
Message-ID: <477742.c3723250442@nixpkgs.nixlore.dev>
In-Reply-To: <477742@nixpkgs.nixlore.dev>
References: <477742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477742#issuecomment-3723250442
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `lib.licenses.unfreeRedistributableFirmware` sorts of can, as it's considered as "free" to make us build it. We use it for linux-firmware too. Indeed, before we "redistribute redistributable packages", there is no way to solve this problem unless we added an additional option to the license, such as "allowHydra" or something like that.
