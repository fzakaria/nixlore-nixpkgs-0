From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.2.14 -> 6.0.0, switch to Qt6
Date: Fri, 06 Feb 2026 05:48:41 +0000
Message-ID: <487214.c3858164896@nixpkgs.nixlore.dev>
In-Reply-To: <487214@nixpkgs.nixlore.dev>
References: <487214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487214#issuecomment-3858164896
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm gonna be real here, Krita is basically the only relevant thing holding up the removal of most of KDE Frameworks 5 from nixpkgs, and I would really, _really_ like to see those gone (and so would upstream, though the relationship between Frameworks and Krita upstreams is above my pay grade). Dropping the Qt5 build of Krita will probably let us drop low three digits other packages.
