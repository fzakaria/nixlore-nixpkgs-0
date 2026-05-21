From: "jjwatt" <jjwatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deps-fnl: fix interpreter execution path
Date: Thu, 21 May 2026 20:39:24 +0000
Message-ID: <522737.c4512576471@nixpkgs.nixlore.dev>
In-Reply-To: <522737@nixpkgs.nixlore.dev>
References: <522737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522737#issuecomment-4512576471
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now understand why it was done the other way after playing around with deps for a bit. Some things don't work with this implementation, but the original doesn't work at all (doesn't even start) for me. I'm going to try something else.
