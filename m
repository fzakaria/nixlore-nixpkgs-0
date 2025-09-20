From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphanet: rename from `freenet`
Date: Sat, 20 Sep 2025 12:11:24 +0000
Message-ID: <429858.c3314934221@nixpkgs.nixlore.dev>
In-Reply-To: <429858@nixpkgs.nixlore.dev>
References: <429858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429858#issuecomment-3314934221
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed a commit to also rename the NixOS module. However, I have not changed the created user, which still has the name "freenet". The reason for this is that the directory `/var/lib/freenet` is currently hardcoded and that means that the owner and uid of the old "freenet" user could be different than the new desired "hyphanet" one. This could lead to breakage of the service.

How do we introduce a migration step for this or should we just leave it as a manual intervention step for the user?
