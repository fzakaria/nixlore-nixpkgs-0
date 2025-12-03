From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: v4l2loopback with testing kernel
Date: Wed, 03 Dec 2025 08:37:28 +0000
Message-ID: <453831.c3605673177@nixpkgs.nixlore.dev>
In-Reply-To: <453831@nixpkgs.nixlore.dev>
References: <453831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453831#issuecomment-3605673177
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see an issue on their repo either, but it looks like most of the recent commits have been focused on 6.18 compatibility, such as this one https://github.com/v4l2loopback/v4l2loopback/commit/3b09d3c53997f5f05e8d0db9222706585dbbe67a. I'm able to bump v4l2loopback's src to v0.15.3 locally and that seems to fix the module build against 6.18.
