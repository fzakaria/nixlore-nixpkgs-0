From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sun, 24 Aug 2025 03:00:06 +0000
Message-ID: <436020.c3217676923@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3217676923
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not aware of any such policy in nixpkgs as a whole but I still believe you've brought up a valid concern, however, quoting https://github.com/NixOS/nixpkgs/pull/409110#pullrequestreview-2864799032 mirrors have their own advantages over just fetching from git. 

I don't think planning for XZ style attacks would be fruitful since I believe the main crux of XZ is that upstream was already compromised with a malicious actor who took control rather than being just about the delivery mechanism. A similar attack could just be done by compromising Savannah's cgit instance or the old fashioned merging bad commits. 

Emacs (hopefully) isn't in the state XZ was in where this could happen undetected.
