From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.3.0-2.25603.1 -> 5.3.0-2.25604.5
Date: Fri, 19 Dec 2025 13:58:03 +0000
Message-ID: <471327.r3598718722@nixpkgs.nixlore.dev>
In-Reply-To: <471327@nixpkgs.nixlore.dev>
References: <471327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471327#pullrequestreview-3598718722
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.  I guess we could improve dotnet-hook to make this sort of patching less hacky.

I guess in theory this could be backported since it shouldn't break with old-sdk projects, but it seems a little risky.  Maybe we should wait a bit?

Reviewed-by: corngood <corngood@users.noreply.github.com>
