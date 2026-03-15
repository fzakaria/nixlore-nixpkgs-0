From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salmon: fix broken build
Date: Sun, 15 Mar 2026 03:58:30 +0000
Message-ID: <497683.c4062144959@nixpkgs.nixlore.dev>
In-Reply-To: <497683@nixpkgs.nixlore.dev>
References: <497683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497683#issuecomment-4062144959
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related: https://github.com/NixOS/nixpkgs/issues/445447

IIUC, setting `cmake_minimum_required(...)` to something which applies the same policy is the more forward-compatible fix for this type of thing
