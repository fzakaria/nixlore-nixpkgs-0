From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsignal-jni: move env variables into env
Date: Thu, 20 Aug 2026 22:16:57 +0000
Message-ID: <554442.c5362673963@nixpkgs.nixlore.dev>
In-Reply-To: <554442@nixpkgs.nixlore.dev>
References: <554442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554442#issuecomment-5362673963
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it was only available via a let binding before, but I had to expose it to make the upgrade script work properly, since else I wouldn't be able to use the convenience of `nix-update`, and I like the idea of @r-ryantm upgrading my package, without having to do it manually when I get the notification that upstream made a new release.
