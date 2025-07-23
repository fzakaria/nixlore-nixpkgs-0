From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Wed, 23 Jul 2025 22:08:24 +0000
Message-ID: <426828.c3110545523@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3110545523
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that home-manager's `toKDL` is not included in the comparison: it is fundamentally incompatible with the schema that my serializer and this PR uses; it cannot actually represent all KDL documents, as it assumes nodes in a document have unique names and order doesn't matter (both of which don't hold for niri)

This is not accurate - it supports both duplicate nodes and control over ordering. I believe it can generically create any combination of KDL nodes.
