From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphonePackages.linphone-desktop: build failure on linux-x86_64
Date: Tue, 16 Dec 2025 15:42:21 +0000
Message-ID: <470112.c3661190589@nixpkgs.nixlore.dev>
In-Reply-To: <470112@nixpkgs.nixlore.dev>
References: <470112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470112#issuecomment-3661190589
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, setting `fetchSubmodules = true;` causes it to fetch using git.

> Do we know that the commit ID/hash has stayed the same?

I thought this might be the issue. Them backporting changes and updating the tag. But the commit that 5.4.67 points to landed a couple weeks ago, and they seem to just cut very frequent patch releases so backporting would surprise me.

Is it possible there's some git artifact left over even after we delete the `.git` directory?
