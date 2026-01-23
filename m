From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: add official icon
Date: Fri, 23 Jan 2026 19:38:00 +0000
Message-ID: <482912.c3792026612@nixpkgs.nixlore.dev>
In-Reply-To: <482912@nixpkgs.nixlore.dev>
References: <482912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482912#issuecomment-3792026612
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns I have a feeling we were working at the same time, so you probably missed [my comment](https://github.com/NixOS/nixpkgs/pull/482912#issuecomment-3791710442) and updated commit.

My research tells me that URL should be stable, so I'm gonna stick with `fetchurl` for now, but you're welcome to make `fetchAppIcon` in a separate PR if you like.  I included what I learned about the Apple App Store's API in that comment.
