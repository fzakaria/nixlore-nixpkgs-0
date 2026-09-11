From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Fri, 11 Sep 2026 20:50:15 +0000
Message-ID: <507455.c5640472335@nixpkgs.nixlore.dev>
In-Reply-To: <507455@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#issuecomment-5640472335
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am closing this PR because I no longer have the motivation to continue the work. In hindsight, I think it would have been better to separate the GTK3 fix from the default-first lookup change and simply revive #271037.

The default-first versus hardcoded-first policy question remains unresolved. Anyone interested in continuing can build on either PR and use the implementations and testing reports recorded in both.
