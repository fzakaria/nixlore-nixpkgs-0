From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Sun, 03 May 2026 08:49:28 +0000
Message-ID: <515997.c4365790619@nixpkgs.nixlore.dev>
In-Reply-To: <515997@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#issuecomment-4365790619
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're already in a freeze period: https://github.com/NixOS/nixpkgs/issues/503391 - I now it's not really a breaking change, but given there's a lot of packages affected, maybe you can submit upstream now and then coming back to this change post-release? Maybe we'll be able to import an accepted upsteam commit at that point. There's no rush for this, right?

(we can always backport to the release if it's good)
