From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Fix broken backup test
Date: Sat, 03 Oct 2026 18:13:30 +0000
Message-ID: <569841.c5972047947@nixpkgs.nixlore.dev>
In-Reply-To: <569841@nixpkgs.nixlore.dev>
References: <569841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569841#issuecomment-5972047947
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, technically the test started failing because of the original PR + https://github.com/NixOS/nixpkgs/pull/569026, which was a fix for it. RemainAfterExit hid the issue to begin with.

The more serious issue, though, is that all CI checks are green for that PR. Apparently NixOS tests aren't run as a part of the checks anymore?
