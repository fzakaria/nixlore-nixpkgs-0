From: "cmdorexe" <cmdorexe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: adjust to symlink to _7zz
Date: Fri, 03 Oct 2025 05:58:45 +0000
Message-ID: <433137.c3364371436@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137#issuecomment-3364371436
X-GitHub-Login: cmdorexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac , thank you for your work on improving this package. I'd like to raise a concern about the removal of 7z.so - this change seems somewhat counterproductive for the following reasons:

The 7z.so library is actively used by various third-party tools and scripts (such as file managers, custom archiving utilities, and plugins) that depend on its presence in the system. Removing it may lead to:
1,)Breaking existing user workflows.
2.)Requiring modifications in downstream projects.
3.)Complicating migration for users who rely on this functionality.

Perhaps we could consider alternative approaches:
a,)Keep 7z.so as an optional component?!
b,)Provide clear documentation about the transition and suggest temporary solutions for affected users!
