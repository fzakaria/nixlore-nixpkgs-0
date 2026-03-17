From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.20.5 -> 0.20.7
Date: Tue, 17 Mar 2026 01:07:38 +0000
Message-ID: <500547.c4071653460@nixpkgs.nixlore.dev>
In-Reply-To: <500547@nixpkgs.nixlore.dev>
References: <500547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500547#issuecomment-4071653460
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have requested to give a clear notice on startup, as well as removing the online identifier assigned to the user, but the author was being almostly ignorant.

https://github.com/vicinaehq/vicinae/issues/1218

From the perspective of a distro, I think it is quite concerning that the software tracks the kernel version with a unique identifier, which means the author can (not mean they will) know users' common IP addresses and what potential vulnerabilities exist on their systems (since we only perform updates with specific combinations).
