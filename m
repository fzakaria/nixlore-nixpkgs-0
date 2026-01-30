From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Fri, 30 Jan 2026 17:29:41 +0000
Message-ID: <472655.c3824846900@nixpkgs.nixlore.dev>
In-Reply-To: <472655@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#issuecomment-3824846900
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting up `devTools` correctly seems to have been the problem on my previous round of testing. With this commit picked onto master I could build an example Qt5 program, and the cmake files look good now.
