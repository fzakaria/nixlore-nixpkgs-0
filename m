From: "abiriadev" <abiriadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: drop
Date: Thu, 12 Mar 2026 04:55:55 +0000
Message-ID: <495887.c4043976672@nixpkgs.nixlore.dev>
In-Reply-To: <495887@nixpkgs.nixlore.dev>
References: <495887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495887#issuecomment-4043976672
X-GitHub-Login: abiriadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it really necessary? As `neofetch` is just a tiny shell script, it doesn't really need a huge amount of maintenance. It still works perfectly fine in many cases, as far as I know.

>There are probably still a lot of consumers of this package (outside of nixpkgs), but I agree with the removal, especially since the project has been archived upstream.

As mentioned, it has incredibly LARGE downstreams. I'm sure a lot of them will have trouble migrating to the latest nixpkgs.
