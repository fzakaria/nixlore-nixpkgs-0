From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lomiri.*: Fix CMake 4 compat
Date: Wed, 15 Oct 2025 10:10:41 +0000
Message-ID: <450821.c3405629982@nixpkgs.nixlore.dev>
In-Reply-To: <450821@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821#issuecomment-3405629982
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest commit should either fix `dbus-cpp`, or make the output abit more verbose to help with debugging.

> Command: `nixpkgs-review pr 450821 --package nixosTests.lomiri`

(If you want to be *super* thorough, some of the packages that are end-user applications also have their own VM tests, like `lomiri.teleports`. But I don't think any of them to have functional changes from any of this.)
