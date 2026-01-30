From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 30 Jan 2026 06:27:41 +0000
Message-ID: <483099.r3726369806@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#pullrequestreview-3726369806
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Using `wrapGAppsHook4` solves the issues with the menus for me!
- Regarding `pciutils` and `libGL`, maybe this is an issue with `firefox-esr`? (See https://github.com/NixOS/nixpkgs/pull/472322#issue-3746755456).
