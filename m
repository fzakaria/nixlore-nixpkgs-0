From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-intentbuilderc: init at 1.0.1
Date: Tue, 14 Apr 2026 15:30:14 +0000
Message-ID: <509997.c4245139209@nixpkgs.nixlore.dev>
In-Reply-To: <509997@nixpkgs.nixlore.dev>
References: <509997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509997#issuecomment-4245139209
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve For the first part, this is a tool which was not available before and prevented building Darwin packages cleanly. It will get used by other packages over time, like the linked hammerspoon. Right now it will have no usage by definition.

But also that's why I posted it as a draft - so it can be tested there and potentially cherry picked.
