From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unsloth-desktop: init at 0.1.804-beta
Date: Fri, 04 Sep 2026 05:20:18 +0000
Message-ID: <559716.r5109456024@nixpkgs.nixlore.dev>
In-Reply-To: <559716@nixpkgs.nixlore.dev>
References: <559716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559716#pullrequestreview-5109456024
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a deb pkg right?
So can we package it like google chrome instead of making an FHS env? 

I am not entirely sure myself. So CC @K900 and @mdaniels5757 

Commands like sudo won't work in a sandbox (saying just as an example, not necessarily this will have to invoke sudo at any point).
