From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mos: cannot start on login
Date: Fri, 22 May 2026 15:06:00 +0000
Message-ID: <515901.c4519869477@nixpkgs.nixlore.dev>
In-Reply-To: <515901@nixpkgs.nixlore.dev>
References: <515901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515901#issuecomment-4519869477
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce the problem on the Mac; it correctly starts on launch, and is visible in `launchctl`:
```
user@MacBookPro:~/ > launchctl print gui/$(id -u) | grep com.caldis.Mos
		     995      - 	application.com.caldis.Mos.32574853.32575041
```
My guess is it could be due to missing permissions for the application startup?
