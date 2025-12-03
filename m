From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windmill: Only test package on x86_64-linux
Date: Wed, 03 Dec 2025 12:01:48 +0000
Message-ID: <467235.c3606528117@nixpkgs.nixlore.dev>
In-Reply-To: <467235@nixpkgs.nixlore.dev>
References: <467235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467235#issuecomment-3606528117
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa would you mind if we merged this PR ?

This doesnt make the work of maintaining multiple packages if we have to remember small details like this. On every update we have to stop and consider , is this really breaking or not ?

I would like to merge this and we can re enable the tests at a later point in time when this is fixed. We are not waiting on anything, but this will reduce our cognitive load in trying to figure our if the failure is genuine or not.
