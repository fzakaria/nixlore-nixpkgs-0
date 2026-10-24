From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: drop
Date: Sat, 24 Oct 2026 10:23:48 +0000
Message-ID: <578188.c6383065973@nixpkgs.nixlore.dev>
In-Reply-To: <578188@nixpkgs.nixlore.dev>
References: <578188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578188#issuecomment-6383065973
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stance we had so far was (as far as i understood):
- removing something that was already broken is not a breaking change (e.g. removing failing packages)
- removing pure libraries that are no longer used in tree is not a breaking change
- removing working packages an end user may realistically want to install is a breaking change
  - "want to install" affords some leeway, in that e.g. blatantly insecure garbage is something a user may want to know about rather than blindly installing something
  - this *could* include upstream deprecation

But i don't think we have that documented anywhere, i'd like to defer to @Scrumplex to make that final call here.
