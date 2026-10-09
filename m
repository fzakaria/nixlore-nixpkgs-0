From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {lomiri,lomiri-qt6}.lomiri-ui-extras: Fix CUPS test page finding
Date: Fri, 09 Oct 2026 20:11:25 +0000
Message-ID: <567821.c6088463272@nixpkgs.nixlore.dev>
In-Reply-To: <567821@nixpkgs.nixlore.dev>
References: <567821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567821#issuecomment-6088463272
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite sure what's pulling in all the Haskell stuff, maybe the `meta` change to CUPS somehow…?

Test page is prolly gonna end up getting tested in #570669, to make sure that Lomiri's printing dialogue works.
