From: "lunar-seal" <lunar-seal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sun, 02 Aug 2026 17:08:01 +0000
Message-ID: <548099.c5159439545@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#issuecomment-5159439545
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added wry and darwin now. It evaluates on darwin at least :)

We have to see if upstream Sable considers cef or wry as "stable" for linux on release. The unsupported config should be then dropped.

What should work is:

Login via OIDC
Using the chat
Voicechat
Screensharing
Sharing Location

Videos are currently broken, but so is it for Sable upstream in my browser. 

Resizing the window on CEF may cause the app to hang, but this is an upstream problem.

I'll get an update script done tomorrow, and then I'll check the latest version.

Appreciate someone else interested in getting this into nixpkgs, added you as a co-maintainer @ToasterUwU
