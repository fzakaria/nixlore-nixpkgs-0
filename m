From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Thu, 26 Nov 2026 22:43:16 +0000
Message-ID: <562711.c7204927245@nixpkgs.nixlore.dev>
In-Reply-To: <562711@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#issuecomment-7204927245
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually had `autoPatchelfHook` there already but didn't realize it works with `runtimeDependencies`, moved all the libraries there from `postFixup`, thank you!!

and thank you a lot for testing rhythia for that long, I really appreciate it :3
