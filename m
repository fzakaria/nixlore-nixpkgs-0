From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Fri, 25 Sep 2026 12:52:37 +0000
Message-ID: <510072.c5832681927@nixpkgs.nixlore.dev>
In-Reply-To: <510072@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#issuecomment-5832681927
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient From looking into the optional dependencies, this isn't expressed correctly upstream. However, I've worked around it on this PR in 821547c, and it is now overrideable. Basically, source plugins can depend on host tools or other packages, but they're not always used in every BuildStream project. A clearer way to express this is a good idea.

Like-wise, with the `buildstream-plugins` package in Nixpkgs, I will also add a overriding approach to that, and tag you in that.

If you can please test again, that would be great. I am unable to reproduce.

Thank you.
