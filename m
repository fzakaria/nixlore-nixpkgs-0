From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Wed, 09 Sep 2026 15:41:18 +0000
Message-ID: <507455.c5604591704@nixpkgs.nixlore.dev>
In-Reply-To: <507455@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#issuecomment-5604591704
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I unfortunately lack the time right now to have a closer look at this and am currently unfamiliar with both the old mechanism and the changes made here, but here are some questions that came to my mind. 

It's possible they are irrelevant / already answered, but I wanted to leave them here just in case:

1. Why does this only apply to GTK 3 apps? What about GTK 4? Was this tested with GTK 4? Is there any specific reason the logic differs between GTK 3 and GTK 4? What about non-GTK apps and services using gschemas? 
2. Was this already tested under GNOME and GTK3-ecosystem DEs like XGCE?
