From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Fri, 24 Oct 2025 13:02:13 +0000
Message-ID: <448456.c3443053050@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3443053050
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even when running Resolve on Nvidia I am now currently experiencing the issue of existing projects hanging on load. I have managed to identify a good and bad nixos-unstable channel update, but it seems to be a problem outside the pkg closure, unfortunately. It will take some time to bisect it further, and I can’t say for certain whether it’s the same issue as here or not.
