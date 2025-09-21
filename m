From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: xslt rendering broken, gives white (blank) page
Date: Sun, 21 Sep 2025 20:44:53 +0000
Message-ID: <430666.c3316252015@nixpkgs.nixlore.dev>
In-Reply-To: <430666@nixpkgs.nixlore.dev>
References: <430666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430666#issuecomment-3316252015
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for leaving you hanging for that long, but fwiw I have good news. 

I found the issue! I am not sure why I didn't notice the issue sooner, but it is what it is.

Will file a PR for unstable/master soon and then backport that to release-25.05. Meaning the fix will likely reach you some time within the coming 7 days.
