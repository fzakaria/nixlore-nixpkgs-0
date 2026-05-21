From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Thu, 21 May 2026 19:23:09 +0000
Message-ID: <512018.c4512036921@nixpkgs.nixlore.dev>
In-Reply-To: <512018@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#issuecomment-4512036921
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been meaning to comment here for a while, but I've been running / testing this PR & using `nixos-rebuild switch --ask-elevate-password --elevate run0 [...]` for a few weeks now and it's working great :)

initially I didn't like the idea of having to run an agent / set a polkit rule on the remote, but you've handled this in a really elegant way and I learned a lot from reading your code, thanks for writing this!
