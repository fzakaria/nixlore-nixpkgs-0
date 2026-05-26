From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: warn if wrappers are disabled and wrappers are defined
Date: Tue, 26 May 2026 14:15:32 +0000
Message-ID: <519464.c4544922723@nixpkgs.nixlore.dev>
In-Reply-To: <519464@nixpkgs.nixlore.dev>
References: <519464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519464#issuecomment-4544922723
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this change doesn't make sense and is not aligned with how NixOS works in other places. `enableWrappers` was explictly introduced to not have to disable every single wrapper but to just not have any wrappers at all. 

I think this is a non-solution. Why would you set this to false if you wanted some wrappers and why would you need a warning for every single wrapper that you haven't disabled.

This change should be reverted.
