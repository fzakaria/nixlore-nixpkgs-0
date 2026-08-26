From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: "Can't open Firefox because a copy of Firefox is already open" error when running on MacOS Golden Gate Developer Beta 2+
Date: Wed, 26 Aug 2026 02:31:42 +0000
Message-ID: <535123.c5419763698@nixpkgs.nixlore.dev>
In-Reply-To: <535123@nixpkgs.nixlore.dev>
References: <535123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535123#issuecomment-5419763698
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded to Beta and reproduced it. I know what's going on and I have a prototype of a fix locally but it will need some polishing. It will also need adjustment to Home Manager module for Firefox. Also, to retain current profile, a manual action will be required from a user (ideally, executed before upgrade to 27).

Will update with more details in next days.
