From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Tue, 24 Mar 2026 11:28:43 +0000
Message-ID: <497015.c4117442300@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#issuecomment-4117442300
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont want to delay this PR further, but just a couple of thoughts.

If the tmp rules aren't helping that much and we need to change permissions via execstartpre, we might be able to use a default acl on the parent directory so that permissions are inherited correctly.

This execstartpre clutch is not ideal, but I've got a similar problem with prefect, so if I find something more elegant, I'll report back.
