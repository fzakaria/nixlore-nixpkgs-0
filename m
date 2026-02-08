From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: 1.0.4 -> 1.1.2
Date: Sun, 08 Feb 2026 01:10:35 +0000
Message-ID: <485750.c3865880210@nixpkgs.nixlore.dev>
In-Reply-To: <485750@nixpkgs.nixlore.dev>
References: <485750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485750#issuecomment-3865880210
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there actually no users of appstream-qt5 left in the tree?

I don't think so, the only packages I found using appstream-qt are
- Discover (qt6)
- `plasma-workspace` (qt6)
- `frameworkintegration` (qt5 version doesn't depend on appstream-qt, qt6 does)
